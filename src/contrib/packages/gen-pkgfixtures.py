"""Generates the package-manager K1 fixtures in tests/packages/src (claude-docs
docs/tiko-comparison/PACKAGES-0.2.1.md, phase K1). Every tree id is computed here with hashlib,
not by tiko: the sha256-tree1 rule (sha256sum lines in UTF-8 path order, hashed again) over
the files the package keeps.

    python src/contrib/packages/gen-pkgfixtures.py

fx/            the "remote" side: url archives and a git bundle
  lexicon-1.0.0.tar.gz      package 'lexicon', module word
  greet-1.0.0.tar.gz     package 'greet', module hello; excludes docs/; depends on lexicon (as 'lex') by a
                         RELATIVE url (file:lexicon-1.0.0.tar.gz), resolved against fx/
  greet-bad.tar.gz       greet with one byte changed: its tree is not greet's
  evil.tar.gz            a member named ../evil.tiko
  scratch.bundle         git package 'scratch', module stuff: tag v0.1.0 (annotated) returns
                         42, the next commit (HEAD, untagged) returns 43
app1/ app2/    two projects with the same dependencies: greet by url, scratch by git tag
twocore/       app with path deps lib1 and lib2, each with a dependency named 'core':
               lib1's is lexicon (url), lib2's is scratch (git)
bad/           greet's hash on greet-bad's archive (TKO1364)
evil/          evil.tar.gz (TKO1367)
conflict/      lib1 wants scratch by tag v0.1.0, lib2 by HEAD's rev (TKO1363)
ids.txt        the tree ids and the commits, for the tests' expectations
Commits are made with fixed names and dates, so the commit ids are the same every run.
The .tar.gz BYTES follow the Python build's zlib (WSL's differ from Windows'); the tree ids, the
bundle and the commits do not. The fixtures are committed: regenerate only to change them.
"""
import gzip, hashlib, io, os, shutil, subprocess, sys, tarfile, tempfile

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
OUT = os.path.join(ROOT, "tests", "packages", "src")


def tree_id(files, excludes=()):
    """files: {relpath: bytes}. The sha256-tree1 id of what is kept."""
    keep = []
    for p, data in files.items():
        if any(seg.startswith(".git") for seg in p.split("/")):
            continue
        if any(p == e or p.startswith(e.rstrip("/") + "/") for e in excludes):
            continue
        keep.append((p.encode("utf-8"), data))
    keep.sort(key=lambda x: x[0])
    lines = b"".join(hashlib.sha256(d).hexdigest().encode() + b"  " + p + b"\n" for p, d in keep)
    return "sha256-tree1:" + hashlib.sha256(lines).hexdigest()


def targz(top, files):
    bio = io.BytesIO()
    with tarfile.open(fileobj=bio, mode="w", format=tarfile.PAX_FORMAT) as t:
        ti = tarfile.TarInfo(top + "/"); ti.type = tarfile.DIRTYPE; ti.mode = 0o755; ti.mtime = 0
        t.addfile(ti)
        for p in sorted(files):
            ti = tarfile.TarInfo(top + "/" + p); ti.size = len(files[p]); ti.mode = 0o644; ti.mtime = 0
            ti.uid = ti.gid = 0; ti.uname = ti.gname = ""
            t.addfile(ti, io.BytesIO(files[p]))
    return gzip.compress(bio.getvalue(), compresslevel=6, mtime=0)


def put(rel, data):
    path = os.path.join(OUT, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as f:
        f.write(data if isinstance(data, bytes) else data.encode("utf-8"))


def mod(name, body):
    return ('#module "%s"\n' % name + body).encode()


shutil.rmtree(OUT, ignore_errors=True)
ids = {}

# ---------------------------------------------------------------- url packages
lexicon = {
    "tiko.toml": b'[package]\nname = "lexicon"\nversion = "1.0.0"\n',
    "word/word.tiko": mod("word", 'public function Text( ) as string\n    return "word"\nend function\n'),
}
ids["lexicon"] = tree_id(lexicon)
put("fx/lexicon-1.0.0.tar.gz", targz("lexicon-1.0.0", lexicon))

greet_toml = ('[package]\nname = "greet"\nversion = "1.0.0"\nexclude = ["docs"]\n\n[dependencies]\n'
              'lex = { url = "file:lexicon-1.0.0.tar.gz", hash = "%s" }\n' % ids["lexicon"]).encode()
greet = {
    "tiko.toml": greet_toml,
    "hello/hello.tiko": mod("hello", '#import "lex/word"\n'
                            'public function Greeting( ) as string\n    return "hello from greet, " & word.Text( )\nend function\n'),
    "docs/readme.md": b"# greet\nNot part of the tree hash.\n",
}
ids["greet"] = tree_id(greet, ["docs"])
put("fx/greet-1.0.0.tar.gz", targz("greet-1.0.0", greet))
bad = dict(greet)
bad["hello/hello.tiko"] = bad["hello/hello.tiko"].replace(b"hello from greet", b"hellO from greet")
put("fx/greet-bad.tar.gz", targz("greet-1.0.0", bad))

bio = io.BytesIO()
with tarfile.open(fileobj=bio, mode="w", format=tarfile.PAX_FORMAT) as t:
    for name, data in [("evil-1.0/tiko.toml", b'[package]\nname = "evil"\n'), ("evil-1.0/../evil.tiko", b"x")]:
        ti = tarfile.TarInfo(name); ti.size = len(data); ti.mtime = 0
        t.addfile(ti, io.BytesIO(data))
put("fx/evil.tar.gz", gzip.compress(bio.getvalue(), mtime=0))

# ---------------------------------------------------------------- git package
env = dict(os.environ, GIT_AUTHOR_NAME="tiko", GIT_AUTHOR_EMAIL="tiko@example.invalid",
           GIT_COMMITTER_NAME="tiko", GIT_COMMITTER_EMAIL="tiko@example.invalid",
           GIT_AUTHOR_DATE="2026-01-01T00:00:00Z", GIT_COMMITTER_DATE="2026-01-01T00:00:00Z",
           GIT_CONFIG_GLOBAL=os.devnull, GIT_CONFIG_NOSYSTEM="1")


def git(*args, cwd):
    return subprocess.run(["git", *args], cwd=cwd, env=env, check=True, capture_output=True, text=True).stdout.strip()


scratch = {
    "tiko.toml": b'[package]\nname = "scratch"\nversion = "0.1.0"\n',
    "stuff/stuff.tiko": mod("stuff", "public function Answer( ) as int32\n    return 42\nend function\n"),
    ".gitignore": b"out/\n",
}
tmp = tempfile.mkdtemp()
try:
    repo = os.path.join(tmp, "scratch")
    os.makedirs(repo)
    git("init", "-q", "-b", "main", cwd=repo)
    git("config", "core.autocrlf", "false", cwd=repo)
    for p, d in scratch.items():
        os.makedirs(os.path.dirname(os.path.join(repo, p)) or repo, exist_ok=True)
        with open(os.path.join(repo, p), "wb") as f:
            f.write(d)
    git("add", "-A", cwd=repo)
    git("commit", "-q", "-m", "scratch 0.1.0", cwd=repo)
    git("tag", "-a", "v0.1.0", "-m", "v0.1.0", cwd=repo)
    ids["scratch_v010_rev"] = git("rev-parse", "HEAD", cwd=repo)
    ids["scratch_v010"] = tree_id(scratch)
    with open(os.path.join(repo, "stuff/stuff.tiko"), "wb") as f:
        f.write(mod("stuff", "public function Answer( ) as int32\n    return 43\nend function\n"))
    git("commit", "-q", "-am", "after 0.1.0", cwd=repo)
    ids["scratch_head_rev"] = git("rev-parse", "HEAD", cwd=repo)
    git("bundle", "create", "-q", os.path.join(tmp, "scratch.bundle"), "--all", cwd=repo)
    with open(os.path.join(tmp, "scratch.bundle"), "rb") as f:
        put("fx/scratch.bundle", f.read())
finally:
    shutil.rmtree(tmp, ignore_errors=True)

# ---------------------------------------------------------------- projects
deps1 = ('greet = { url = "file:../fx/greet-1.0.0.tar.gz", hash = "%s" }\n'
         'scratch = { git = "../fx/scratch.bundle", tag = "v0.1.0" }\n' % ids["greet"])
main1 = ('#import "greet/hello"\n#import "scratch/stuff"\n'
         'print hello.Greeting( )\nprint stuff.Answer( )\n')
for app in ("app1", "app2"):
    put(app + "/tiko.toml", '[package]\nname = "%s"\n\n[dependencies]\n%s' % (app, deps1))
    put(app + "/main.tiko", main1)

put("twocore/app/tiko.toml", '[package]\nname = "app"\n\n[dependencies]\n'
    'lib1 = { path = "../lib1" }\nlib2 = { path = "../lib2" }\n')
put("twocore/app/main.tiko", '#import "lib1/a"\n#import "lib2/b"\nprint a.Describe( )\nprint b.Number( )\n')
put("twocore/lib1/tiko.toml", '[package]\nname = "lib1"\n\n[dependencies]\n'
    'core = { url = "file:../../fx/lexicon-1.0.0.tar.gz", hash = "%s" }\n' % ids["lexicon"])
put("twocore/lib1/a/a.tiko", mod("a", '#import "core/word"\npublic function Describe( ) as string\n    return "lib1: " & word.Text( )\nend function\n'))
put("twocore/lib2/tiko.toml", '[package]\nname = "lib2"\n\n[dependencies]\n'
    'core = { git = "../../fx/scratch.bundle", tag = "v0.1.0" }\n')
put("twocore/lib2/b/b.tiko", mod("b", '#import "core/stuff"\npublic function Number( ) as int32\n    return stuff.Answer( )\nend function\n'))

put("conflict/app/tiko.toml", '[package]\nname = "app"\n\n[dependencies]\n'
    'lib1 = { path = "../lib1" }\nlib2 = { path = "../lib2" }\n')
put("conflict/app/main.tiko", 'print 1\n')
put("conflict/lib1/tiko.toml", '[package]\nname = "lib1"\n\n[dependencies]\n'
    'scratch = { git = "../../fx/scratch.bundle", tag = "v0.1.0" }\n')
put("conflict/lib2/tiko.toml", '[package]\nname = "lib2"\n\n[dependencies]\n'
    'scratch = { git = "../../fx/scratch.bundle", rev = "%s" }\n' % ids["scratch_head_rev"])

put("bad/tiko.toml", '[package]\nname = "bad"\n\n[dependencies]\n'
    'greet = { url = "file:../fx/greet-bad.tar.gz", hash = "%s" }\n' % ids["greet"])
put("bad/main.tiko", 'print 1\n')
put("evil/tiko.toml", '[package]\nname = "evilapp"\n\n[dependencies]\n'
    'evil = { url = "file:../fx/evil.tar.gz", hash = "%s" }\n' % ids["lexicon"])
put("evil/main.tiko", 'print 1\n')

put("ids.txt", "".join("%s %s\n" % kv for kv in sorted(ids.items())))
for k, v in sorted(ids.items()):
    print(k, v)
