"""Generates the std/archive test fixtures in tests/codegen/src/archive/ and their table,
vectors.txt, which tests/codegen/src/std-archive.tiko reads. Every expected value is Python's:
zlib for raw DEFLATE, gzip, tarfile, hashlib. Deterministic: run it again and nothing changes.

    python src/contrib/archive/gen-archtest.py

Table lines (space-separated; a path or name that may hold spaces is hex):
    inflate <file> ok <length> <sha256>        | inflate <file> err <CODE>
    gunzip  <file> ok <length> <sha256>        | gunzip  <file> err <CODE>
    tar <file> <strip> <maxEntries> <maxBytes> ok <count> <sha256 of the listing>
    tar <file> <strip> <maxEntries> <maxBytes> err <CODE>
    path <hex of a UTF-8 path> ok|bad
The listing of an extracted tar is "<sha256 of the file>  <path>\\n" per file, sorted by path.
"""
import gzip, hashlib, io, os, struct, sys, tarfile, zlib

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
OUT = os.path.join(ROOT, "tests", "codegen", "src", "archive")
rows = []

def put(name, data):
    with open(os.path.join(OUT, name), "wb") as f:
        f.write(data)

def sha(b):
    return hashlib.sha256(b).hexdigest()

def lcg(n, seed=12345):
    out = bytearray()
    x = seed
    for _ in range(n):
        x = (x * 1103515245 + 12345) & 0x7FFFFFFF
        out.append((x >> 16) & 255)
    return bytes(out)

def raw_deflate(data, level=6, strategy=zlib.Z_DEFAULT_STRATEGY):
    c = zlib.compressobj(level, zlib.DEFLATED, -15, 9, strategy)
    return c.compress(data) + c.flush()

# ---------------------------------------------------------------- DEFLATE

text = (b"The quick brown fox jumps over the lazy dog. " * 40) + bytes(range(256))
inputs = {
    "empty": b"",
    "one": b"a",
    "text": text,
    "run": b"a" * 100000,                       # length 258 at distance 1, over and over
    "noise": lcg(20000),                        # literals: few matches
    "far": lcg(32768, 7) + lcg(300, 7),         # a match at distance 32768, the largest
    "stored": lcg(66000, 3),                    # level 0: two stored blocks (65535 + rest)
}
plans = [
    ("empty", 6, zlib.Z_DEFAULT_STRATEGY), ("one", 6, zlib.Z_DEFAULT_STRATEGY),
    ("text", 1, zlib.Z_DEFAULT_STRATEGY), ("text", 6, zlib.Z_DEFAULT_STRATEGY),
    ("text", 9, zlib.Z_DEFAULT_STRATEGY), ("text", 6, zlib.Z_FIXED),
    ("text", 6, zlib.Z_HUFFMAN_ONLY), ("text", 6, zlib.Z_RLE),
    ("run", 9, zlib.Z_DEFAULT_STRATEGY), ("run", 6, zlib.Z_FIXED),
    ("noise", 6, zlib.Z_DEFAULT_STRATEGY), ("far", 9, zlib.Z_DEFAULT_STRATEGY),
    ("stored", 0, zlib.Z_DEFAULT_STRATEGY), ("empty", 0, zlib.Z_DEFAULT_STRATEGY),
]
for name, level, strat in plans:
    data = inputs[name]
    fn = "d-%s-%d-%d.bin" % (name, level, strat)
    put(fn, raw_deflate(data, level, strat))
    rows.append("inflate %s ok %d %s" % (fn, len(data), sha(data)))

class Bits:
    def __init__(self):
        self.out = bytearray(); self.acc = 0; self.n = 0
    def put(self, v, n):                        # n bits, first bit lowest
        self.acc |= v << self.n; self.n += n
        while self.n >= 8:
            self.out.append(self.acc & 255); self.acc >>= 8; self.n -= 8
    def huff(self, code, n):                    # Huffman codes go most significant bit first
        for i in range(n - 1, -1, -1):
            self.put((code >> i) & 1, 1)
    def done(self):
        if self.n: self.out.append(self.acc & 255)
        return bytes(self.out)

def fixed_lit(b, sym):
    if sym < 144: b.huff(0x30 + sym, 8)
    elif sym < 256: b.huff(0x190 + sym - 144, 9)
    elif sym < 280: b.huff(sym - 256, 7)
    else: b.huff(0xC0 + sym - 280, 8)

# A match before any output: distance 1 with nothing written.
b = Bits(); b.put(1, 1); b.put(1, 2); fixed_lit(b, 257); b.huff(0, 5); fixed_lit(b, 256)
put("x-toofar.bin", b.done()); rows.append("inflate x-toofar.bin err ARC_CORRUPT")
put("x-type3.bin", bytes([0x07])); rows.append("inflate x-type3.bin err ARC_CORRUPT")
put("x-nlen.bin", bytes([0x01, 5, 0, 0, 0]) + b"hello"); rows.append("inflate x-nlen.bin err ARC_CORRUPT")
# Dynamic: HLIT 0, HDIST 0, HCLEN 0 (4 code-length codes), each of length 1: over-subscribed.
b = Bits(); b.put(1, 1); b.put(2, 2); b.put(0, 5); b.put(0, 5); b.put(0, 4)
for _ in range(4): b.put(1, 3)
put("x-oversub.bin", b.done()); rows.append("inflate x-oversub.bin err ARC_CORRUPT")
whole = raw_deflate(text, 6)
put("x-cut.bin", whole[: len(whole) // 2]); rows.append("inflate x-cut.bin err ARC_TRUNCATED")
# 100000 bytes into a 65536-byte limit: the test runs this one with MaxBytes = 65536.
put("x-big.bin", raw_deflate(inputs["run"], 6)); rows.append("inflatecap x-big.bin 65536 err ARC_TOO_LARGE")

# ---------------------------------------------------------------- gzip

def gz(data, mtime=0):
    return gzip.compress(data, compresslevel=6, mtime=mtime)

put("g-text.gz", gz(text)); rows.append("gunzip g-text.gz ok %d %s" % (len(text), sha(text)))
put("g-empty.gz", gz(b"")); rows.append("gunzip g-empty.gz ok 0 %s" % sha(b""))
two = gz(b"first member\n") + gz(b"second member\n")
put("g-two.gz", two); rows.append("gunzip g-two.gz ok %d %s" % (27, sha(b"first member\nsecond member\n")))
# Every optional header field: FEXTRA, FNAME, FCOMMENT, FHCRC.
body = raw_deflate(text, 6)
hdr = bytes([31, 139, 8, 2 | 4 | 8 | 16]) + struct.pack("<I", 0) + bytes([0, 255])
hdr += struct.pack("<H", 4) + b"XYZW" + b"name.txt\0" + b"a comment\0"
hdr += struct.pack("<H", zlib.crc32(hdr) & 0xFFFF)
full = hdr + body + struct.pack("<II", zlib.crc32(text), len(text))
put("g-fields.gz", full); rows.append("gunzip g-fields.gz ok %d %s" % (len(text), sha(text)))
good = gz(text)
bad = bytearray(good); bad[-8] ^= 1
put("x-crc.gz", bytes(bad)); rows.append("gunzip x-crc.gz err ARC_CHECKSUM")
bad = bytearray(good); bad[-1] ^= 1
put("x-isize.gz", bytes(bad)); rows.append("gunzip x-isize.gz err ARC_CHECKSUM")
put("x-trail.gz", good + b"junk"); rows.append("gunzip x-trail.gz err ARC_CORRUPT")
bad = bytearray(good); bad[2] = 9
put("x-method.gz", bytes(bad)); rows.append("gunzip x-method.gz err ARC_UNSUPPORTED")
put("x-gzcut.gz", good[:-3]); rows.append("gunzip x-gzcut.gz err ARC_TRUNCATED")
put("x-notgz.gz", b"PK\3\4 not gzip at all, but long enough"); rows.append("gunzip x-notgz.gz err ARC_CORRUPT")

# ---------------------------------------------------------------- tar

def tar_bytes(members, fmt=tarfile.PAX_FORMAT, pax_global=None):
    bio = io.BytesIO()
    with tarfile.open(fileobj=bio, mode="w", format=fmt, pax_headers=pax_global or {},
                      encoding="utf-8", errors="surrogateescape") as t:
        for m in members:
            kind, name = m[0], m[1]
            ti = tarfile.TarInfo(name)
            ti.mtime = 0; ti.uid = ti.gid = 0; ti.uname = ti.gname = ""
            if kind == "f":
                ti.size = len(m[2]); ti.mode = 0o644
                t.addfile(ti, io.BytesIO(m[2]))
            elif kind == "d":
                ti.type = tarfile.DIRTYPE; ti.mode = 0o755; t.addfile(ti)
            elif kind == "l":
                ti.type = tarfile.SYMTYPE; ti.linkname = m[2]; t.addfile(ti)
            elif kind == "h":
                ti.type = tarfile.LNKTYPE; ti.linkname = m[2]; t.addfile(ti)
            elif kind == "p":
                ti.type = tarfile.FIFOTYPE; t.addfile(ti)
    return bio.getvalue()

def listing(members, strip):
    files = []
    for m in members:
        if m[0] != "f": continue
        p = m[1].split("/")[strip:]
        files.append(("/".join(p).encode("utf-8"), m[2]))
    files.sort(key=lambda x: x[0])
    return len(files), sha(b"".join(sha(d).encode() + b"  " + p + b"\n" for p, d in files))

def tar_case(fn, members, strip=0, fmt=tarfile.PAX_FORMAT, err=None, max_entries=10000, max_bytes=512 * 1024 * 1024,
             pax_global=None):
    put(fn, gz(tar_bytes(members, fmt, pax_global)))
    if err:
        rows.append("tar %s %d %d %d err %s" % (fn, strip, max_entries, max_bytes, err))
    else:
        n, h = listing(members, strip)
        rows.append("tar %s %d %d %d ok %d %s" % (fn, strip, max_entries, max_bytes, n, h))

top = "csv-1.2.0"
long_dir = "/".join(["segment%02d" % i for i in range(12)])            # 107 characters: pax or prefix
github = [
    ("d", top + "/"), ("f", top + "/tiko.toml", b'[package]\r\nname = "csv"\r\n'),
    ("d", top + "/src/"), ("f", top + "/src/reader.tiko", text),
    ("f", top + "/src/empty.ti", b""), ("f", top + "/src/block.bin", lcg(512, 9)),
    ("f", top + "/src/block1.bin", lcg(513, 9)), ("f", top + "/src/" + long_dir + "/deep.tiko", b"deep\n"),
    ("f", top + "/src/na\u00efve-\u00e9.tiko", "\u00e9".encode("utf-8")),
]
tar_case("t-github.tar.gz", github, strip=1, pax_global={"comment": "0123456789abcdef0123456789abcdef01234567"})
tar_case("t-gnu.tar.gz", github, strip=1, fmt=tarfile.GNU_FORMAT)
tar_case("t-ustar.tar.gz", [("f", "a/" + "p" * 120 + "/f.txt", b"prefix field\n"), ("f", "b.txt", b"b")],
         fmt=tarfile.USTAR_FORMAT)
tar_case("t-plain.tar.gz", [("f", "x.txt", b"x"), ("d", "dir/"), ("f", "dir/y.txt", b"y")])
tar_case("t-symlink.tar.gz", [("f", "a.txt", b"a"), ("l", "b.txt", "a.txt")], err="ARC_LINK")
tar_case("t-hardlink.tar.gz", [("f", "a.txt", b"a"), ("h", "b.txt", "a.txt")], err="ARC_LINK")
tar_case("t-fifo.tar.gz", [("p", "pipe")], err="ARC_LINK")
tar_case("t-dotdot.tar.gz", [("f", "ok.txt", b"ok"), ("f", "../evil.txt", b"x")], err="ARC_UNSAFE_PATH")
tar_case("t-inner-dotdot.tar.gz", [("f", "a/../../evil.txt", b"x")], err="ARC_UNSAFE_PATH")
tar_case("t-abs.tar.gz", [("f", "/etc/evil", b"x")], err="ARC_UNSAFE_PATH")
tar_case("t-case.tar.gz", [("f", "src/A.txt", b"1"), ("f", "src/a.txt", b"2")], err="ARC_UNSAFE_PATH")
tar_case("t-twice.tar.gz", [("f", "a.txt", b"1"), ("f", "a.txt", b"2")], err="ARC_UNSAFE_PATH")
tar_case("t-filedir.tar.gz", [("f", "x", b"1"), ("f", "x/y", b"2")], err="ARC_UNSAFE_PATH")
tar_case("t-device.tar.gz", [("f", "src/con.tiko", b"1")], err="ARC_UNSAFE_PATH")
tar_case("t-backslash.tar.gz", [("f", "a\\b.txt", b"1")], err="ARC_UNSAFE_PATH")
tar_case("t-trailingdot.tar.gz", [("f", "a./b.txt", b"1")], err="ARC_UNSAFE_PATH")
tar_case("t-colon.tar.gz", [("f", "a:b.txt", b"1")], err="ARC_UNSAFE_PATH")
tar_case("t-entries.tar.gz", [("f", "f%d.txt" % i, b"x") for i in range(5)], err="ARC_TOO_LARGE", max_entries=3)
tar_case("t-bytes.tar.gz", [("f", "big.bin", lcg(5000, 1))], err="ARC_TOO_LARGE", max_bytes=4096)
# A name that is not UTF-8: the byte C3 alone (ustar, which writes the name's bytes as they are).
tar_case("t-badutf8.tar.gz", [("f", "a\udcc3.txt", b"1")], fmt=tarfile.USTAR_FORMAT, err="ARC_UNSAFE_PATH")
raw = bytearray(tar_bytes([("f", "a.txt", b"hello")]))
raw[0] ^= 0x20                                                       # the name changes, the checksum does not
put("t-checksum.tar.gz", gz(bytes(raw))); rows.append("tar t-checksum.tar.gz 0 10000 536870912 err ARC_CHECKSUM")
raw = tar_bytes([("f", "a.txt", lcg(2000, 5))])
put("t-cut.tar.gz", gz(raw[:1024])); rows.append("tar t-cut.tar.gz 0 10000 536870912 err ARC_TRUNCATED")

# ---------------------------------------------------------------- CheckPath

for p, ok in [("src/a.tiko", True), ("a/b/c/d.e", True), ("na\u00efve.txt", True), (".hidden/x", True),
              ("", False), ("/abs", False), ("a//b", False), ("./a", False), ("a/..", False), ("a\\b", False),
              ("C:/x", False), ("a/con", False), ("NUL.txt", False), ("com1", False), ("com10", True),
              ("lpt9.x", False), ("a.", False), ("a /b", False), ("x\x01y", False), ("a?b", False),
              ("p" * 200, True), ("p" * 201, False)]:
    rows.append("path %s %s" % (p.encode("utf-8").hex() or "-", "ok" if ok else "bad"))

with open(os.path.join(OUT, "vectors.txt"), "w", newline="\n") as f:
    f.write("# Generated by src/contrib/archive/gen-archtest.py -- do not edit.\n")
    for r in rows:
        f.write(r + "\n")
print("%d vectors in %s" % (len(rows), OUT))
