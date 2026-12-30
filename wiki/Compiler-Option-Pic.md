[Home](Home) › **Compiler Option: -pic**

# Compiler Option: -pic

Generate position-independent code (Unix shared libraries)

Syntax

`-pic`

Description

The `-pic` compiler option tells the compiler to generate position-independent code, which a Unix shared library needs. It is not needed for an executable.

 [`-dll` or `-dylib`](Compiler-Option-Dll) turns it on by itself. You only have to specify `-pic` with [`-c`](Compiler-Option-C) or [`-lib`](Compiler-Option-Lib), for object files or libraries that will be linked into a shared library later.

 `-pic` is implemented by passing `-fPIC` to clang.

Platform Differences

- Windows needs no such option: `-pic` for `windows-x86_64` is error `TKO0123`.

See also

- [Using the Command Line](Quick-Start#compile-a-program)

---

*Reproduced from the [FreeBASIC Wiki Manual](https://www.freebasic.net/wiki/) under the [GNU Free Documentation License 1.3](https://www.gnu.org/licenses/fdl-1.3.html) — with no Invariant Sections, no Front-Cover Texts and no Back-Cover Texts. Copyright © the FreeBASIC project and wiki contributors. See [License](License).*
