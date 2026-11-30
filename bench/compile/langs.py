#!/usr/bin/env python3
"""langs.py -- compile time of the same programs in tiko, C, C++, Rust, Zig and Odin (Windows).

    python bench/compile/langs.py --work <scratch> [--runs 5] [--only small|medium]
                                  [--langs tiko,c,...] [--modes debug,release] [--json out.json]

Every case is a whole build -- process start to exit, link included, exe on disk -- timed from
outside. Each build runs inside a Job object, so besides wall time it records the CPU time of the
whole process tree (rustc's threads, tiko's clang -c children, link.exe ...), how many processes
the build started, and the job's peak committed memory.

Programs:
  small   hello, plus eight Benchmarks Game programs from bench/game (one algorithm in every
          language; pidigits and regex-redux are left out because they link GMP/PCRE2)
  medium  an application-shaped program GENERATED here in all six languages from one template,
          at 100 and 400 blocks (type + method + string formatting + array loop with a switch,
          about 25 lines a block). Each language's output is checked against a checksum
          computed in Python.

Modes: debug = each compiler's default command (no optimisation flags); release = -O2 or its
equivalent (rustc -C opt-level=3, zig -O ReleaseFast, odin -o:speed, cl /O2).

Caches: zig gets a fresh --cache-dir for every build (else a rebuild is a cache hit) and a
global cache warmed once, untimed, per mode (compiler_rt etc., the analogue of the prebuilt
runtimes the other toolchains ship). tiko keeps its default module cache, warmed once.
"""
import argparse, ctypes, ctypes.wintypes as wt, json, os, shutil, statistics, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
BENCH = os.path.dirname(HERE)
REPO = os.path.dirname(BENCH)
GAME = os.path.join(BENCH, "game")
TOOLS = os.path.join(os.path.dirname(REPO), "bench-tools")   # C:\dev\bench-tools

SMALL = ["binary-trees", "fannkuch-redux", "fasta", "k-nucleotide", "mandelbrot", "n-body",
         "reverse-complement", "spectral-norm"]
MEDIUM = {"medium-100": 100, "medium-400": 400}
EXT = {"tiko": "tiko", "c": "c", "cpp": "cpp", "rust": "rs", "zig": "zig", "odin": "odin"}

# ------------------------------------------------------------------ generated medium programs

def item_desc_len(i):
    return len(f"item{i} #{i} @ {i}.25")

def expected_checksum(n):
    g = 0
    for i in range(1, n + 1):
        K, k = i % 11 + 1, i % 5 + 1
        best = 0
        for j in range(16):
            v = j * K
            m = v % 4
            if m == 0: best += v * k
            elif m == 1: best -= v
            else: best ^= j
            if best > 100000: best = int(best / 3)
        g += best + item_desc_len(i)
    return g

def gen_tiko(n):
    o = ["dim shared as int32 g_count\n"]
    for i in range(1, n + 1):
        K, k = i % 11 + 1, i % 5 + 1
        o.append(f"""type Item{i}
    as int32 id
    as string name
    as float64 price
    declare function Describe( ) as string
end type
function Item{i}.Describe( ) as string
    return name & " #" & str( id ) & " @ " & str( price )
end function
function Score{i}( arr( ) as int32, byval k as int32 ) as int32
    dim as int32 best = 0
    for j as int32 = lbound( arr ) to ubound( arr )
        select case arr( j ) mod 4
        case 0 : best += arr( j ) * k
        case 1 : best -= arr( j )
        case 2, 3 : best xor= j
        end select
        if best > 100000 then best \\= 3
    next
    return best
end function
sub Run{i}( )
    dim as int32 arr( 0 to 15 )
    for j as int32 = 0 to 15 : arr( j ) = j * {K} : next
    dim as Item{i} it
    it.id = {i} : it.name = "item{i}" : it.price = {i}.25
    dim as string d = it.Describe( )
    g_count += Score{i}( arr( ), {k} ) + len( d )
end sub
""")
    o += [f"Run{i}( )\n" for i in range(1, n + 1)]
    o.append("print g_count\n")
    return "".join(o)

def gen_c(n):
    o = ["#include <stdint.h>\n#include <stdio.h>\n\nstatic int32_t g_count;\n\n"]
    for i in range(1, n + 1):
        K, k = i % 11 + 1, i % 5 + 1
        o.append(f"""typedef struct {{ int32_t id; const char *name; double price; }} Item{i};

static int item{i}_describe(const Item{i} *it, char *buf, size_t cap) {{
    return snprintf(buf, cap, "%s #%d @ %g", it->name, (int)it->id, it->price);
}}

static int32_t score{i}(const int32_t *arr, int n, int32_t k) {{
    int32_t best = 0;
    for (int32_t j = 0; j < n; j++) {{
        switch (arr[j] % 4) {{
        case 0: best += arr[j] * k; break;
        case 1: best -= arr[j]; break;
        case 2: case 3: best ^= j; break;
        }}
        if (best > 100000) best /= 3;
    }}
    return best;
}}

static void run{i}(void) {{
    int32_t arr[16];
    for (int32_t j = 0; j < 16; j++) arr[j] = j * {K};
    Item{i} it = {{ {i}, "item{i}", {i}.25 }};
    char d[64];
    int len = item{i}_describe(&it, d, sizeof d);
    g_count += score{i}(arr, 16, {k}) + len;
}}

""")
    o.append("int main(void) {\n")
    o += [f"    run{i}();\n" for i in range(1, n + 1)]
    o.append('    printf("%d\\n", (int)g_count);\n    return 0;\n}\n')
    return "".join(o)

def gen_cpp(n):
    o = ["#include <cstdint>\n#include <cstdio>\n#include <format>\n#include <span>\n"
         "#include <string>\n#include <vector>\n\nstatic int32_t g_count;\n\n"]
    for i in range(1, n + 1):
        K, k = i % 11 + 1, i % 5 + 1
        o.append(f"""struct Item{i} {{
    int32_t id;
    std::string name;
    double price;
    std::string describe() const {{ return std::format("{{}} #{{}} @ {{}}", name, id, price); }}
}};

static int32_t score{i}(std::span<const int32_t> arr, int32_t k) {{
    int32_t best = 0;
    for (size_t j = 0; j < arr.size(); ++j) {{
        switch (arr[j] % 4) {{
        case 0: best += arr[j] * k; break;
        case 1: best -= arr[j]; break;
        case 2: case 3: best ^= int32_t(j); break;
        }}
        if (best > 100000) best /= 3;
    }}
    return best;
}}

static void run{i}() {{
    std::vector<int32_t> arr(16);
    for (int32_t j = 0; j < 16; ++j) arr[j] = j * {K};
    Item{i} it{{ {i}, "item{i}", {i}.25 }};
    std::string d = it.describe();
    g_count += score{i}(arr, {k}) + int32_t(d.size());
}}

""")
    o.append("int main() {\n")
    o += [f"    run{i}();\n" for i in range(1, n + 1)]
    o.append('    std::printf("%d\\n", int(g_count));\n}\n')
    return "".join(o)

def gen_rust(n):
    o = []
    for i in range(1, n + 1):
        K, k = i % 11 + 1, i % 5 + 1
        o.append(f"""struct Item{i} {{
    id: i32,
    name: String,
    price: f64,
}}

impl Item{i} {{
    fn describe(&self) -> String {{
        format!("{{}} #{{}} @ {{}}", self.name, self.id, self.price)
    }}
}}

fn score{i}(arr: &[i32], k: i32) -> i32 {{
    let mut best: i32 = 0;
    for (j, &v) in arr.iter().enumerate() {{
        match v % 4 {{
            0 => best += v * k,
            1 => best -= v,
            2 | 3 => best ^= j as i32,
            _ => {{}}
        }}
        if best > 100000 {{
            best /= 3;
        }}
    }}
    best
}}

fn run{i}(g: &mut i32) {{
    let mut arr = vec![0i32; 16];
    for j in 0..16 {{
        arr[j] = j as i32 * {K};
    }}
    let it = Item{i} {{ id: {i}, name: String::from("item{i}"), price: {i}.25 }};
    let d = it.describe();
    *g += score{i}(&arr, {k}) + d.len() as i32;
}}

""")
    o.append("fn main() {\n    let mut g: i32 = 0;\n")
    o += [f"    run{i}(&mut g);\n" for i in range(1, n + 1)]
    o.append('    println!("{}", g);\n}\n')
    return "".join(o)

def gen_zig(n):
    o = ['const std = @import("std");\n\nvar g_count: i32 = 0;\n\n']
    for i in range(1, n + 1):
        K, k = i % 11 + 1, i % 5 + 1
        o.append(f"""const Item{i} = struct {{
    id: i32,
    name: []const u8,
    price: f64,

    fn describe(self: *const Item{i}, a: std.mem.Allocator) ![]u8 {{
        return std.fmt.allocPrint(a, "{{s}} #{{d}} @ {{d}}", .{{ self.name, self.id, self.price }});
    }}
}};

fn score{i}(arr: []const i32, k: i32) i32 {{
    var best: i32 = 0;
    for (arr, 0..) |v, j| {{
        switch (@rem(v, 4)) {{
            0 => best += v * k,
            1 => best -= v,
            2, 3 => best ^= @as(i32, @intCast(j)),
            else => {{}},
        }}
        if (best > 100000) best = @divTrunc(best, 3);
    }}
    return best;
}}

fn run{i}(a: std.mem.Allocator) !void {{
    var arr: [16]i32 = undefined;
    for (&arr, 0..) |*x, j| x.* = @as(i32, @intCast(j)) * {K};
    const it = Item{i}{{ .id = {i}, .name = "item{i}", .price = {i}.25 }};
    const d = try it.describe(a);
    g_count += score{i}(&arr, {k}) + @as(i32, @intCast(d.len));
}}

""")
    o.append("pub fn main(init: std.process.Init) !void {\n    const a = init.arena.allocator();\n")
    o += [f"    try run{i}(a);\n" for i in range(1, n + 1)]
    o.append("    var buf: [256]u8 = undefined;\n"
             "    var stdout: std.Io.File.Writer = .init(.stdout(), init.io, &buf);\n"
             "    const out = &stdout.interface;\n"
             '    try out.print("{d}\\n", .{g_count});\n    try out.flush();\n}\n')
    return "".join(o)

def gen_odin(n):
    o = ['package main\n\nimport "core:fmt"\n\ng_count: i32\n\n']
    for i in range(1, n + 1):
        K, k = i % 11 + 1, i % 5 + 1
        o.append(f"""Item{i} :: struct {{
    id:    i32,
    name:  string,
    price: f64,
}}

item{i}_describe :: proc(it: ^Item{i}) -> string {{
    return fmt.tprintf("%s #%d @ %v", it.name, it.id, it.price)
}}

score{i} :: proc(arr: []i32, k: i32) -> i32 {{
    best: i32 = 0
    for v, j in arr {{
        switch v % 4 {{
        case 0: best += v * k
        case 1: best -= v
        case 2, 3: best ~= i32(j)
        }}
        if best > 100000 {{ best /= 3 }}
    }}
    return best
}}

run{i} :: proc() {{
    arr: [16]i32
    for j in 0 ..< 16 {{ arr[j] = i32(j) * {K} }}
    it := Item{i}{{id = {i}, name = "item{i}", price = {i}.25}}
    d := item{i}_describe(&it)
    g_count += score{i}(arr[:], {k}) + i32(len(d))
}}

""")
    o.append("main :: proc() {\n")
    o += [f"    run{i}()\n" for i in range(1, n + 1)]
    o.append("    fmt.println(g_count)\n}\n")
    return "".join(o)

HELLO = {
    "tiko": 'print "hello"\n',
    "c": '#include <stdio.h>\nint main(void) { puts("hello"); return 0; }\n',
    "cpp": '#include <iostream>\nint main() { std::cout << "hello\\n"; }\n',
    "rust": 'fn main() {\n    println!("hello");\n}\n',
    "zig": ('const std = @import("std");\npub fn main(init: std.process.Init) !void {\n'
            '    var buf: [64]u8 = undefined;\n'
            '    var w: std.Io.File.Writer = .init(.stdout(), init.io, &buf);\n'
            '    try w.interface.writeAll("hello\\n");\n    try w.interface.flush();\n}\n'),
    "odin": 'package main\nimport "core:fmt"\nmain :: proc() { fmt.println("hello") }\n',
}
GEN = {"tiko": gen_tiko, "c": gen_c, "cpp": gen_cpp, "rust": gen_rust, "zig": gen_zig, "odin": gen_odin}

# ------------------------------------------------------------------ toolchains

def msvc_env():
    vs = r"C:\Program Files\Microsoft Visual Studio\2022"
    for ed in ("Enterprise", "Professional", "Community", "BuildTools"):
        bat = os.path.join(vs, ed, r"VC\Auxiliary\Build\vcvars64.bat")
        if os.path.isfile(bat):
            out = subprocess.run(f'cmd /s /c ""{bat}" >nul && set"', capture_output=True, text=True,
                                 shell=True).stdout
            env = {}
            for line in out.splitlines():
                if "=" in line:
                    k, v = line.split("=", 1)
                    env[k] = v
            env["VSCMD_SKIP_SENDTELEMETRY"] = "1"
            env["CL_EXE"] = shutil.which("cl", path=env.get("Path") or env.get("PATH"))
            return env
    return None

class TC:
    def __init__(self):
        self.tiko = os.environ.get("BENCH_TIKO") or os.path.join(REPO, r"toolchains\tiko-windows\tiko.exe")
        self.clang = r"C:\Program Files\LLVM\bin\clang.exe"
        self.clangxx = r"C:\Program Files\LLVM\bin\clang++.exe"
        self.gcc = shutil.which("gcc")
        self.gxx = shutil.which("g++")
        self.rustc = shutil.which("rustc")
        self.zig = os.path.join(TOOLS, r"zig\zig.exe")
        self.odin = os.path.join(TOOLS, r"odin\odin.exe")
        self.menv = msvc_env()

def versions(tc):
    def first(cmd, env=None):
        try:
            r = subprocess.run(cmd, capture_output=True, text=True, env=env)
            return ((r.stdout or "") + (r.stderr or "")).strip().splitlines()[0]
        except Exception as e:
            return f"? {e}"
    v = {"tiko": first([tc.tiko, "--version"]), "clang": first([tc.clang, "--version"]),
         "gcc": first([tc.gcc, "--version"]), "rustc": first([tc.rustc, "--version"]),
         "zig": first([tc.zig, "version"]), "odin": first([tc.odin, "version"])}
    if tc.menv:
        v["msvc"] = first([tc.menv["CL_EXE"]], tc.menv)
    return v

# variant: (language, display name, compiler-tag)
VARIANTS = [("tiko", "tiko", "tiko"), ("c", "C (clang)", "clang"), ("c", "C (gcc)", "gcc"),
            ("c", "C (MSVC)", "msvc"), ("cpp", "C++ (clang++)", "clang"), ("cpp", "C++ (g++)", "gcc"),
            ("cpp", "C++ (MSVC)", "msvc"), ("rust", "Rust", "rustc"), ("zig", "Zig", "zig"),
            ("odin", "Odin", "odin")]

def command(tc, lang, tag, mode, src, exe, scratch):
    """argv, env-overrides, prep() for one build."""
    rel = mode == "release"
    env = None
    prep = None
    if lang == "tiko":
        cmd = [tc.tiko, src, "-o", exe] + (["-O2"] if rel else [])
    elif tag in ("clang", "gcc"):
        cc = {("c", "clang"): tc.clang, ("cpp", "clang"): tc.clangxx,
              ("c", "gcc"): tc.gcc, ("cpp", "gcc"): tc.gxx}[(lang, tag)]
        cmd = [cc, src, "-o", exe] + (["-O2"] if rel else [])
        if lang == "cpp":
            cmd.append("-std=c++20")
    elif tag == "msvc":
        objdir = os.path.join(scratch, "obj") + "\\"
        os.makedirs(objdir, exist_ok=True)
        cmd = [tc.menv["CL_EXE"], "/nologo", "/O2" if rel else "/Od", src, "/Fe:" + exe, "/Fo:" + objdir]
        if lang == "cpp":
            cmd += ["/std:c++20", "/EHsc"]
        env = tc.menv
    elif lang == "rust":
        cmd = [tc.rustc, "--edition", "2021", src, "-o", exe] + (["-C", "opt-level=3"] if rel else [])
    elif lang == "zig":
        cache = os.path.join(scratch, "zig-local")
        cmd = [tc.zig, "build-exe", src, "-femit-bin=" + exe, "-mcpu", "baseline",
               "--cache-dir", cache, "--global-cache-dir", os.path.join(scratch, "..", "zig-global-" + mode)]
        if rel:
            cmd += ["-O", "ReleaseFast"]
        def prep():
            if os.path.isdir(cache):
                shutil.rmtree(cache)
    elif lang == "odin":
        cmd = [tc.odin, "build", src, "-file", "-out:" + exe] + (["-o:speed"] if rel else [])
    return cmd, env, prep

# ------------------------------------------------------------------ timing (Job object)

k32 = ctypes.WinDLL("kernel32", use_last_error=True)
ntdll = ctypes.WinDLL("ntdll")
k32.CreateJobObjectW.restype = wt.HANDLE

class BASIC_ACC(ctypes.Structure):
    _fields_ = [("TotalUserTime", ctypes.c_int64), ("TotalKernelTime", ctypes.c_int64),
                ("ThisPeriodTotalUserTime", ctypes.c_int64), ("ThisPeriodTotalKernelTime", ctypes.c_int64),
                ("TotalPageFaultCount", wt.DWORD), ("TotalProcesses", wt.DWORD),
                ("ActiveProcesses", wt.DWORD), ("TotalTerminatedProcesses", wt.DWORD)]

class BASIC_LIMIT(ctypes.Structure):
    _fields_ = [("PerProcessUserTimeLimit", ctypes.c_int64), ("PerJobUserTimeLimit", ctypes.c_int64),
                ("LimitFlags", wt.DWORD), ("MinimumWorkingSetSize", ctypes.c_size_t),
                ("MaximumWorkingSetSize", ctypes.c_size_t), ("ActiveProcessLimit", wt.DWORD),
                ("Affinity", ctypes.c_size_t), ("PriorityClass", wt.DWORD), ("SchedulingClass", wt.DWORD)]

class EXT_LIMIT(ctypes.Structure):
    _fields_ = [("Basic", BASIC_LIMIT), ("Io", ctypes.c_uint64 * 6),
                ("ProcessMemoryLimit", ctypes.c_size_t), ("JobMemoryLimit", ctypes.c_size_t),
                ("PeakProcessMemoryUsed", ctypes.c_size_t), ("PeakJobMemoryUsed", ctypes.c_size_t)]

CREATE_SUSPENDED = 0x4
os.environ["VSCMD_SKIP_SENDTELEMETRY"] = "1"   # no lingering vctip.exe from cl/link

def timed(cmd, cwd, env):
    job = k32.CreateJobObjectW(None, None)
    t0 = time.perf_counter()
    p = subprocess.Popen(cmd, cwd=cwd, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                         creationflags=CREATE_SUSPENDED)
    k32.AssignProcessToJobObject(wt.HANDLE(job), wt.HANDLE(int(p._handle)))
    ntdll.NtResumeProcess(wt.HANDLE(int(p._handle)))
    out, _ = p.communicate()
    # the build is over when the root exits (a compiler waits for its own children); do not wait
    # for daemons a toolchain leaves behind (MSVC's vctip.exe telemetry, mspdbsrv.exe)
    wall = time.perf_counter() - t0
    acc = BASIC_ACC()
    k32.QueryInformationJobObject(wt.HANDLE(job), 1, ctypes.byref(acc), ctypes.sizeof(acc), None)
    lim = EXT_LIMIT()
    k32.QueryInformationJobObject(wt.HANDLE(job), 9, ctypes.byref(lim), ctypes.sizeof(lim), None)
    k32.CloseHandle(wt.HANDLE(job))
    return {"wall": wall, "cpu": (acc.TotalUserTime + acc.TotalKernelTime) / 1e7,
            "procs": acc.TotalProcesses, "peak_mb": lim.PeakJobMemoryUsed / 1048576,
            "rc": p.returncode, "log": out.decode(errors="replace")}

# ------------------------------------------------------------------ cases

def source_for(prog, lang, gen_dir):
    if prog == "hello":
        p = os.path.join(gen_dir, "hello", "hello." + EXT[lang])
        write(p, HELLO[lang])
        return p
    if prog in MEDIUM:
        p = os.path.join(gen_dir, prog, prog.replace("-", "_") + "." + EXT[lang])
        write(p, GEN[lang](MEDIUM[prog]))
        return p
    p = os.path.join(GAME, prog, prog + "." + EXT[lang])
    if not os.path.isfile(p):
        return None
    # zig and odin -file want the file name to be an identifier; copy into the scratch tree
    d = os.path.join(gen_dir, prog)
    q = os.path.join(d, prog.replace("-", "_") + "." + EXT[lang])
    os.makedirs(d, exist_ok=True)
    shutil.copy2(p, q)
    return q

def write(path, text):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", newline="\n") as f:
        f.write(text)

def lines_of(path):
    with open(path, encoding="utf-8", errors="replace") as f:
        return sum(1 for l in f if l.strip())

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", required=True)
    ap.add_argument("--runs", type=int, default=5)
    ap.add_argument("--only", default="", help="small, medium, or a comma list of programs")
    ap.add_argument("--langs", default="", help="comma list of variant display tags (tiko,clang,...) ")
    ap.add_argument("--modes", default="debug,release")
    ap.add_argument("--json", default="")
    a = ap.parse_args()

    tc = TC()
    work = os.path.abspath(a.work)
    gen_dir = os.path.join(work, "src")
    progs = ["hello"] + SMALL + list(MEDIUM)
    if a.only == "small":
        progs = ["hello"] + SMALL
    elif a.only == "medium":
        progs = list(MEDIUM)
    elif a.only:
        progs = a.only.split(",")
    variants = VARIANTS
    if a.langs:
        want = a.langs.split(",")
        variants = [v for v in VARIANTS if v[1] in want or f"{v[0]}-{v[2]}" in want or v[0] in want]
    modes = a.modes.split(",")

    res = {"versions": versions(tc), "runs": a.runs, "results": []}
    print(json.dumps(res["versions"], indent=1), flush=True)
    if a.json and os.path.isfile(a.json):   # resume
        with open(a.json) as f:
            old = json.load(f)
        res["results"] = old.get("results", [])
    done = {(r["prog"], r["variant"], r["mode"]) for r in res["results"]}

    for prog in progs:
        for lang, vname, tag in variants:
            src = source_for(prog, lang, gen_dir)
            if not src:
                continue
            for mode in modes:
                if (prog, vname, mode) in done:
                    continue
                if tag == "msvc" and not tc.menv:
                    continue
                scratch = os.path.join(work, "b", prog, f"{lang}-{tag}-{mode}")
                os.makedirs(scratch, exist_ok=True)
                exe = os.path.join(scratch, prog.replace("-", "_") + ".exe")
                cmd, env, prep = command(tc, lang, tag, mode, src, exe, scratch)
                cwd = os.path.dirname(src)
                # one untimed warm-up build: fills OS file cache, zig's global cache, tiko's module cache
                if prep: prep()
                w = timed(cmd, scratch, env)
                r = {"prog": prog, "lang": lang, "variant": vname, "mode": mode,
                     "lines": lines_of(src), "cmd": " ".join(cmd)}
                if w["rc"] != 0:
                    r.update(rc=w["rc"], error=w["log"][-1500:])
                    print(f"{prog:20} {vname:14} {mode:7} FAILED: {w['log'].strip()[-300:]}", flush=True)
                    res["results"].append(r)
                    continue
                runs = a.runs if w["wall"] < 15 else max(2, a.runs // 2)
                samples = []
                for _ in range(runs):
                    if prep: prep()
                    s = timed(cmd, scratch, env)
                    if s["rc"] != 0:
                        break
                    samples.append(s)
                walls = [s["wall"] for s in samples]
                cpus = [s["cpu"] for s in samples]
                r.update(rc=0, wall_min=min(walls), wall_med=statistics.median(walls),
                         cpu_med=statistics.median(cpus), procs=samples[0]["procs"],
                         peak_mb=max(s["peak_mb"] for s in samples), runs=len(samples),
                         exe=exe, exe_bytes=os.path.getsize(exe))
                res["results"].append(r)
                print(f"{prog:20} {vname:14} {mode:7} wall {r['wall_min']:7.3f} / {r['wall_med']:7.3f}"
                      f"  cpu {r['cpu_med']:7.3f}  procs {r['procs']:3}  {r['peak_mb']:6.0f} MB", flush=True)
                if a.json:
                    with open(a.json, "w") as f:
                        json.dump(res, f, indent=1)
    if a.json:
        with open(a.json, "w") as f:
            json.dump(res, f, indent=1)

if __name__ == "__main__":
    main()
