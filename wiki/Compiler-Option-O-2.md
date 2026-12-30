[Home](Home) › **Compiler Option: -O**

# Compiler Option: -O

Set the optimization level

Syntax

`-O < level >`

Parameters

`level`

The optimization level: `0`, `1`, `2` or `3`, or `s` to optimize for size. It may be joined to the option: `-O2`, `-Os`.

Description

Specifies the optimization level passed to clang, which compiles the code tiko generates. The default is `0`. Any other value, `max` included, is error `TKO0106`.

[`__FB_OPTIMIZE__`](Fb-Optimize) is the level; it is `2` with `-Os`.

An unoptimised build checks array bounds and null pointers in the program's own `.tiko` files; `-O1` and above drop those checks: see [`-fno-checks`](Compiler-Option-Fno-Checks).

See also

- [Using the Command Line](Quick-Start#compile-a-program)

---

*Reproduced from the [FreeBASIC Wiki Manual](https://www.freebasic.net/wiki/) under the [GNU Free Documentation License 1.3](https://www.gnu.org/licenses/fdl-1.3.html) — with no Invariant Sections, no Front-Cover Texts and no Back-Cover Texts. Copyright © the FreeBASIC project and wiki contributors. See [License](License).*
