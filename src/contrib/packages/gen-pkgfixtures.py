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

# ---------------------------------------------------------------- the index (K2)
# index/: a file: package index. packages/<owner>/<name>.toml per package, archives/ beside,
# every source relative to the index. search.toml for 'tiko search'.
#   paulsquires/textutil  1.0.0, 1.1.0, 2.0.0
#   paulsquires/csv       1.2.0 (textutil 1.0), 1.3.0 (1.1), 1.4.0 yanked, 1.5.0 needs tiko 9.0
#   jane/fmt              1.0.0 (textutil 1.1)
ix = {}


def ixpkg(owner, name, ver, files, deps=None, tiko=None, yanked=False):
    top = "%s-%s" % (name, ver)
    src = "archives/%s-%s-%s.tar.gz" % (owner, name, ver)
    put("index/" + src, targz(top, files))
    ix.setdefault("%s/%s" % (owner, name), []).append((ver, src, tree_id(files), deps or {}, tiko, yanked))
    ids["ix_%s_%s" % (name, ver)] = tree_id(files)


for ver in ("1.0.0", "1.1.0", "2.0.0"):
    ixpkg("paulsquires", "textutil", ver, {
        "tiko.toml": ('[package]\nname = "textutil"\nversion = "%s"\n' % ver).encode(),
        "text/text.tiko": mod("text", 'public function Version( ) as string\n    return "textutil %s"\nend function\n' % ver)})
for ver, tu, tk, y in (("1.2.0", "1.0", None, False), ("1.3.0", "1.1", None, False),
                       ("1.4.0", "1.1", None, True), ("1.5.0", "1.1", "9.0", False)):
    ixpkg("paulsquires", "csv", ver, {
        "tiko.toml": ('[package]\nname = "csv"\nversion = "%s"\n\n[dependencies]\n'
                      'tu = { pkg = "paulsquires/textutil", version = "%s" }\n' % (ver, tu)).encode(),
        "row/row.tiko": mod("row", '#import "tu/text"\npublic function Describe( ) as string\n'
                            '    return "csv %s + " & text.Version( )\nend function\n' % ver)},
          deps={"tu": "paulsquires/textutil@" + tu}, tiko=tk, yanked=y)
ixpkg("jane", "fmt", "1.0.0", {
    "tiko.toml": b'[package]\nname = "fmt"\nversion = "1.0.0"\n\n[dependencies]\n'
                 b'textutil = { pkg = "paulsquires/textutil", version = "1.1" }\n',
    "show/show.tiko": mod("show", '#import "textutil/text"\npublic function Render( ) as string\n'
                          '    return "fmt 1.0.0 + " & text.Version( )\nend function\n')},
      deps={"textutil": "paulsquires/textutil@1.1"})


def entry(pid, vers, yank_also=()):
    t = '[package]\nname = "%s"\n' % pid
    for ver, src, tree, deps, tk, y in vers:
        t += '\n[[version]]\nv = "%s"\n' % ver
        if tk:
            t += 'tiko = "%s"\n' % tk
        t += 'source = "%s"\ntree = "%s"\n' % (src, tree)
        if deps:
            t += "deps = { %s }\n" % ", ".join('%s = "%s"' % kv for kv in sorted(deps.items()))
        if y or ver in yank_also:
            t += "yanked = true\n"
    return t


for pid, vers in ix.items():
    put("index/packages/%s.toml" % pid, entry(pid, vers))
put("index/config.toml", '# A fixture index (tests/packages). An index served over https has the same layout.\n'
    '[index]\nname = "fixture"\n')
put("index/search.toml", ''.join('\n[[package]]\nname = "%s"\ndescription = "%s"\nkeywords = [%s]\nlatest = "%s"\n'
    % (n, d, ", ".join('"%s"' % k for k in kw), l) for n, d, kw, l in (
        ("jane/fmt", "Formatting over textutil", ["format", "text"], "1.0.0"),
        ("paulsquires/csv", "CSV rows", ["csv", "parse"], "1.3.0"),
        ("paulsquires/textutil", "Text helpers", ["text", "string"], "2.0.0"))).lstrip("\n"))

# The projects on the index, each read with TIKO_INDEX=file:<its copy of index/>.
put("ix/diamond/tiko.toml", '[package]\nname = "diamond"\n\n[dependencies]\n'
    'csv = { pkg = "paulsquires/csv", version = "1.2" }\nfmt = { pkg = "jane/fmt", version = "1.0" }\n')
put("ix/diamond/main.tiko", '#import "csv/row"\n#import "fmt/show"\nprint row.Describe( )\nprint show.Render( )\n')
put("ix/major/tiko.toml", '[package]\nname = "major"\n\n[dependencies]\n'
    'textutil = { pkg = "paulsquires/textutil", version = "2.0" }\ncsv = { pkg = "paulsquires/csv", version = "1.3" }\n')
put("ix/major/main.tiko", 'print 1\n')
put("ix/upd/tiko.toml", '[package]\nname = "upd"\n\n[dependencies]\n'
    '# the csv rows\ncsv = { pkg = "paulsquires/csv", version = "1.2" }   # raised by tiko update\n')
put("ix/upd/main.tiko", '#import "csv/row"\nprint row.Describe( )\n')
put("ix/edit/tiko.toml", '[package]\nname = "edit"\n\n# kept as it is\n[dependencies]\n'
    '# the rows\ncsv = { pkg = "paulsquires/csv", version = "1.3" }\n')
put("ix/edit/main.tiko", '#import "csv/row"\nprint row.Describe( )\n')
put("ix/edit/t/dev_test.tiko", '#import "std/testing"\n#import "fmt/show"\n\ntest "a dev dependency"\n'
    '    testing.Expect( show.Render( ) = "fmt 1.0.0 + textutil 1.1.0" )\nend test\n')
put("ix/toonew/tiko.toml", '[package]\nname = "toonew"\n\n[dependencies]\n'
    'csv = { pkg = "paulsquires/csv", version = "1.4" }\n')
put("ix/toonew/main.tiko", 'print 1\n')
put("ix/missing/tiko.toml", '[package]\nname = "missing"\n\n[dependencies]\n'
    'nada = { pkg = "nobody/nothing", version = "1.0" }\n')
put("ix/missing/main.tiko", 'print 1\n')
# ---------------------------------------------------------------- publishing (K3)
# pub/fancy: a package ready to publish (paulsquires/fancy 1.0.0, takes textutil 1.1); its
# archive is fx/fancy-1.0.0.tar.gz, made from the same files, so the trees agree.
# pub/drift: fancy's manifest and archive, one file changed (TKO1375, the tag is not this tree).
# pub/urldep: a url dependency (TKO1374). pub/notabove: textutil 1.1.0, below the index's 2.0.0.
# pubidx/main: the index as on main (fixture index + owners/paulsquires.toml, id 1001);
# pubidx/pr: main + packages/paulsquires/fancy.toml (1.0.0), archive beside it;
# pubidx/edit: main with textutil 1.0.0's tree changed -- an edit of a published version.
fancy_toml = ('[package]\nname = "fancy"\nversion = "1.0.0"\ndescription = "Fancy text"\nlicense = "MIT"\n'
              'repository = "https://github.com/PaulSquires/tiko-fancy"\nkeywords = ["text"]\ntiko = "0.2.1"\n\n'
              '[dependencies]\ntu = { pkg = "paulsquires/textutil", version = "1.1" }\n')
fancy = {
    "tiko.toml": fancy_toml.encode(),
    "fancy/fancy.tiko": mod("fancy", '#import "tu/text"\npublic function Banner( ) as string\n'
                            '    return "*** " & text.Version( ) & " ***"\nend function\n'),
}
ids["fancy"] = tree_id(fancy)
put("fx/fancy-1.0.0.tar.gz", targz("tiko-fancy-1.0.0", fancy))
for p_, d_ in fancy.items():
    put("pub/fancy/" + p_, d_)
    put("pub/drift/" + p_, d_.replace(b"***", b"+++") if p_.endswith(".tiko") else d_)
put("pub/urldep/tiko.toml", fancy_toml.replace('tu = { pkg = "paulsquires/textutil", version = "1.1" }',
    'tu = { url = "file:../../fx/lexicon-1.0.0.tar.gz", hash = "%s" }' % ids["lexicon"]))
put("pub/urldep/fancy/fancy.tiko", mod("fancy", 'public function Banner( ) as string\n    return "x"\nend function\n'))
put("pub/notabove/tiko.toml", '[package]\nname = "textutil"\nversion = "1.1.0"\ndescription = "Text helpers"\n'
    'license = "MIT"\nrepository = "https://github.com/PaulSquires/tiko-textutil"\ntiko = "0.2.1"\n')
put("pub/notabove/text/text.tiko", mod("text", 'public function Version( ) as string\n    return "textutil 1.1.0"\nend function\n'))
owner_toml = 'kind = "user"\nlogin = "paulsquires"\ngithub-id = 1001\nmaintainers = []\n'
idx_files = {}
for dp, _, fns in os.walk(os.path.join(OUT, "index")):
    for fn in fns:
        full = os.path.join(dp, fn)
        idx_files[os.path.relpath(full, os.path.join(OUT, "index")).replace(os.sep, "/")] = open(full, "rb").read()
for which in ("main", "pr", "edit"):
    for rp, data in idx_files.items():
        put("pubidx/%s/%s" % (which, rp), data)
    put("pubidx/%s/owners/paulsquires.toml" % which, owner_toml)
with open(os.path.join(OUT, "fx", "fancy-1.0.0.tar.gz"), "rb") as f:
    put("pubidx/pr/archives/paulsquires-fancy-1.0.0.tar.gz", f.read())
put("pubidx/pr/packages/paulsquires/fancy.toml",
    '[package]\nname = "paulsquires/fancy"\ndescription = "Fancy text"\n\n[[version]]\nv = "1.0.0"\ntiko = "0.2.1"\n'
    'license = "MIT"\nsource = "archives/paulsquires-fancy-1.0.0.tar.gz"\ntree = "%s"\n'
    'deps = { tu = "paulsquires/textutil@1.1" }\npublished = "2026-12-11"\n' % ids["fancy"])
tu_entry = idx_files["packages/paulsquires/textutil.toml"].decode()
put("pubidx/edit/packages/paulsquires/textutil.toml",
    tu_entry.replace(ids["ix_textutil_1.0.0"], ids["ix_textutil_1.1.0"], 1))

# csv.toml with 1.3.0 yanked as well: written over the index copy by index-yanked.test.
csv_later = entry("paulsquires/csv", ix["paulsquires/csv"], yank_also=("1.3.0",))

put("ids.txt", "".join("%s %s\n" % kv for kv in sorted(ids.items())))
for k, v in sorted(ids.items()):
    print(k, v)

# index-yanked.test: generated, for it carries csv.toml with 1.3.0 yanked, tree ids and all.
esc = csv_later.replace("\\", "\\\\").replace("\n", "\\n")
with open(os.path.join(ROOT, "tests", "packages", "index-yanked.test"), "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join([
        "'' PACKAGES K2, A YANKED VERSION (generated by src/contrib/packages/gen-pkgfixtures.py): 'tiko update'",
        "'' raises upd's csv from 1.2 to 1.3 (1.4.0 is yanked, 1.5.0 needs tiko 9.0); the index then yanks",
        "'' 1.3.0 too, and 'tiko fetch' on the current lock keeps it, warning TKO1372.",
        "'' TEST: cli",
        "'' ENV: TIKO_PKGSTORE=build/.pkgt/yank/store",
        "'' ENV: TIKO_INDEX=file:build/.pkgt/yank/index",
        "'' CLEAN: build/.pkgt/yank",
        "'' COPY: tests/packages/src => build/.pkgt/yank",
        "'' STEP: update --manifest build/.pkgt/yank/ix/upd",
        "'' STEP-OUT: csv: 1.2 -> 1.3",
        "'' WRITE: build/.pkgt/yank/index/packages/paulsquires/csv.toml :: " + esc,
        "'' ARGS: fetch --manifest build/.pkgt/yank/ix/upd",
        "'' EXPECT-EXIT: 0",
        "'' EXPECT-OUT: TKO1372",
        "'' EXPECT-OUT: 'paulsquires/csv' 1.3.0 is yanked",
        "'' EXPECT-FILE-HAS: build/.pkgt/yank/ix/upd/tiko.toml :: version = \"1.3\" }   # raised by tiko update",
        "'' EXPECT-FILE-HAS: build/.pkgt/yank/ix/upd/tiko.lock :: version = \"1.3.0\"",
        ""]))
