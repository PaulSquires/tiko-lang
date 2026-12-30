[Home](Home) › **Compiler Option: -z**

# Compiler Option: -z

Ignore the `#cmdline` directives of the source files

Syntax

`-z nocmdline`

Description

`-z nocmdline` makes the compiler ignore every `#cmdline` directive in the source files, so that only the real command line sets options. Each ignored `#cmdline` is warning `TKO0373`.

It is the way to compile a source you do not trust: even without it a `#cmdline` cannot set the options listed under [#Cmdline](Preprocessor).

FreeBASIC's other `-z` values (`gosub-setjmp`, `valist-as-ptr`, `no-thiscall`, `no-fastcall`, `fbrt`, `retinflts`, `nobuiltins` and `optabstract`) are accepted and have no effect.

See also

- [Using the Command Line](Quick-Start#compile-a-program)

---

*Reproduced from the [FreeBASIC Wiki Manual](https://www.freebasic.net/wiki/) under the [GNU Free Documentation License 1.3](https://www.gnu.org/licenses/fdl-1.3.html) — with no Invariant Sections, no Front-Cover Texts and no Back-Cover Texts. Copyright © the FreeBASIC project and wiki contributors. See [License](License).*
