#!/usr/bin/env python3
"""langs_verify.py -- run every exe langs.py built and check its output.

    python bench/compile/langs_verify.py <results.json> <work dir>

hello must print 'hello'; medium-N the checksum langs.py computes; a Benchmarks Game program,
at its quick size, the same bytes as the clang-built C program in the same mode.
"""
import hashlib, json, os, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import langs

QUICK = {"binary-trees": "10", "fannkuch-redux": "7", "fasta": "1000", "mandelbrot": "200",
         "n-body": "1000", "spectral-norm": "100"}
STDIN = {"k-nucleotide", "reverse-complement"}

def run(exe, prog, inp):
    args = [QUICK[prog]] if prog in QUICK else []
    stdin = open(inp, "rb") if prog in STDIN else subprocess.DEVNULL
    try:
        r = subprocess.run([exe] + args, stdin=stdin, capture_output=True, timeout=60)
    finally:
        if prog in STDIN:
            stdin.close()
    return r.returncode, r.stdout

def main():
    res = json.load(open(sys.argv[1]))["results"]
    work = sys.argv[2]
    inp = os.path.join(work, "fasta25000.txt")
    fexe = next((r["exe"] for r in res if r["prog"] == "fasta" and r["variant"] == "C (clang)"
                 and r.get("rc") == 0), None)
    if fexe and not os.path.isfile(inp):
        with open(inp, "wb") as f:
            f.write(subprocess.run([fexe, "25000"], capture_output=True).stdout)
    ref = {}
    for r in res:
        if r.get("rc") == 0 and r["variant"] == "C (clang)" and r["prog"] in langs.SMALL:
            ref[(r["prog"], r["mode"])] = run(r["exe"], r["prog"], inp)[1]
    bad = 0
    for r in res:
        if r.get("rc") != 0:
            print(f"BUILD-FAIL {r['prog']:20} {r['variant']:14} {r['mode']}")
            bad += 1
            continue
        rc, out = run(r["exe"], r["prog"], inp)
        if r["prog"] == "hello":
            ok = out.strip() == b"hello"
        elif r["prog"] in langs.MEDIUM:
            ok = out.strip() == str(langs.expected_checksum(langs.MEDIUM[r["prog"]])).encode()
        else:
            ok = out == ref.get((r["prog"], r["mode"]))
        ok = ok and rc == 0
        if not ok:
            bad += 1
            print(f"WRONG {r['prog']:20} {r['variant']:14} {r['mode']}  rc={rc} out={out[:80]!r}")
    print(f"{len(res)} builds, {bad} bad")

if __name__ == "__main__":
    main()
