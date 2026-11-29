# String interpolation

A line of output that mixes text and values reads best when each value sits
where it appears. In a `$"..."` literal, every `{...}` holds an expression,
and its value takes that place in the text.

```tiko
{{#include ../../examples/strings/interpolation.tiko}}
```

**Output**

```text
{{#include ../../examples/strings/interpolation.out}}
```

**A hole is `{` expression, then optionally `,` alignment and `:` spec, then
`}`.** The expression can be a name, arithmetic or a call. The alignment is
C#'s: `,4` right-aligns the value in four columns and `,-10` left-aligns it in
ten. The spec is the one [`strings.Format`](../hello/format.md) uses, so
`{price:.2f}` gives two decimals and `{x:^{cols}}` centres in a width held in
a variable.

**`$"..."` is a call to `strings.Format`**, so the program imports
`std/strings`, the result is a `ustring`, and every spec is checked when the
program compiles. Each hole is evaluated once, from left to right.

`{{` and `}}` are a literal brace. `!$"..."` reads
[escape sequences](escapes.md) as `!"..."` does, and `$"""` starts a
[block string](block.md) that interpolates. A `$"..."` with no hole is an
ordinary string literal.

A hole cannot contain a `"`, because the first `"` ends the literal. Keep
text in a variable and name the variable in the hole.

A brace meant as text needs care, as in a regular expression:

```tiko
{{#include ../../examples/strings/interpregex.tiko}}
```

```text
interpregex.tiko(4,30): error TKO1308: interpolated string: a hole cannot be only a literal; for a brace in the text (a regular expression's '{3}'), write '{{3}}', or use "...", which has no holes
     |
   4 | dim as ustring pattern = $"\d{3}-\d{4}"   '' error: {3} is a hole
     |                              ^~
```

A hole that holds only a number is refused rather than read as one. Write the
pattern as an ordinary `"..."` literal, where braces are text.

```admonish danger title="Pitfall"
In FreeBASIC, `$"..."` means a string with no escape sequences, so code
written for fbc may hold braces in one: a WMI moniker or a regular
expression. In tiko those braces are holes. Write such text as `"..."`, which
means the same in both compilers.
```

```admonish warning title="Status in this version"
String interpolation arrives after tiko 0.1.8, the toolchain this site is
pinned to. The listings on this page were compiled and run with the
development toolchain; the harness reports them as blocked (`pin-0.1.8`)
until the pin moves to a release that has them.
```

### Activities

1. Print a three-line receipt with item names left-aligned in 12 columns
   and prices right-aligned to two decimals.
2. Write `{qty:s}` in a hole and read the compiler's message. Which spec
   types does an integer take?
