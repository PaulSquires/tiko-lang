[Home](Home) › **Compiler Option: -o**

# Compiler Option: -o

Set the output file path/name

Syntax

`-o < output file >`

Parameters

`output file`

The name, with optional path, of the file to write. It is used as given: no extension is added.

Description

When the command links, `-o` names the program, DLL or library, as [`-x`](Compiler-Option-X) does; `-x` wins when both are given. Without either, the output takes the name of the first source file.

`tiko a.bas b.bas -o out/app.exe`

With [`-c`](Compiler-Option-C), `-o` names an object file. By default an object file takes the name of its source file, with an `.o` extension. An `-o` belongs to the source file before it:

`tiko -c 1.bas -o 1.o`  
 `tiko -c 1.bas -o 1.o 2.bas -o 2.o`

An `-o` before every source file names the object file of the last one. Give each source file one `-o` at most: a second is ignored without a message.

The [`-v`](Compiler-Option-V) option makes the compiler show the actual file names that it uses.

See also

- [Compiler Option: -c](Compiler-Option-C)
- [Using the Command Line](Quick-Start#compile-a-program)

---

*Reproduced from the [FreeBASIC Wiki Manual](https://www.freebasic.net/wiki/) under the [GNU Free Documentation License 1.3](https://www.gnu.org/licenses/fdl-1.3.html) — with no Invariant Sections, no Front-Cover Texts and no Back-Cover Texts. Copyright © the FreeBASIC project and wiki contributors. See [License](License).*
