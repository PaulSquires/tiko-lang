[Home](Home) › **Compiler Option: -w**

# Compiler Option: -w

Set minimum warning level

Syntax

`-w level | all | none | pedantic | error`

Parameters

`level`

A number. FreeBASIC gives each of its warnings a level, and the ones below this level are hidden.

`all`

Hides nothing, the same as a `level` of zero (`0`). This is the default.

`pedantic`

The same as `all`.

`none`

Hides every warning that FreeBASIC has too.

`error`

Report warnings as errors, as `-Werror` does. The compiler exits with an error code and writes no output.

Description

The `-w` compiler option determines which compiler warnings are output. It can be specified multiple times: the last level wins, and `error` stays in force whatever level follows it.

 A warning that only tiko has is not hidden by `-w`; `-Wno-<id>`, for example `-Wno-TKO0830`, hides one warning by its id.

 FreeBASIC's other words (`param`, `escape`, `next`, `funcptr`, `constness`, `suffix`, `signedness` and `upcast`) are accepted, but they add no warnings: tiko reads them, like any word it does not know, as level `0`.

See also

- [Using the Command Line](Quick-Start#compile-a-program)

---

*Reproduced from the [FreeBASIC Wiki Manual](https://www.freebasic.net/wiki/) under the [GNU Free Documentation License 1.3](https://www.gnu.org/licenses/fdl-1.3.html) — with no Invariant Sections, no Front-Cover Texts and no Back-Cover Texts. Copyright © the FreeBASIC project and wiki contributors. See [License](License).*
