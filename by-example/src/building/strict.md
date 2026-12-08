# Strict files

FreeBASIC's rules let a lot through. A `float64` result rounds into an
`int32` without a word, a count turns into a flag, and an array index is only
checked when someone remembered `-exx`. A file that wants stricter rules says
so with `#strict` on a line of its own:

```tiko
#strict

function Total( scores( ) as int32, byval count as int32 ) as int32
    dim as int32 sum = 0
    for i as int32 = 1 to count
        sum += scores( i )
    next
    return sum
end function

function Mean( scores( ) as int32 ) as int32
    dim as int32 n = ubound( scores ) - lbound( scores ) + 1
    return Total( scores( ), n ) / n
end function

dim scores( 1 to 3 ) as int32 = { 70, 85, 90 }
dim as boolean passed = Mean( scores( ) )
print Mean( scores( ) ), passed
print Total( scores( ), 4 )        '' one too many
```

**Output**

```text
strict.tiko(13,5): error TKO1340: in a #strict file 'float64' does not convert to 'int32' silently: round it with cint( ) or truncate it with fix( )
strict.tiko(17,16): error TKO1341: in a #strict file 'int32' does not convert to boolean silently: compare it, as in '<> 0', or write cbool( )
```

`/` divides as floating point, so `Mean` was rounding a `float64` into its
`int32` result, and `passed` was true for any mean but 0. Written out, as
`return cint( Total( scores( ), n ) / n )` and
`dim as boolean passed = Mean( scores( ) ) >= 75`, the program compiles, and
the last line stops it, with no `-exx` anywhere:

```text
 82            true

Aborting due to runtime error 6 (out of bounds array access) at line 6 of strict.tiko(), 
'SCORES' accessed with invalid index = 4, must be between 1 and 3
```

Without `#strict`, the same fixed program prints ` 245` for the last line,
read from past the end of the array.

| In a strict file | |
|---|---|
| `TKO1340` | a float into an integer |
| `TKO1341` | a number into a `boolean`; a comparison, `andalso`, `orelse` and `not` of one are truth values and pass |
| `TKO1342` | a number, a `boolean` or another enum into an enum: write `cast( Level, 1 )` |
| `TKO1343` | a method overriding a virtual one without `override` |
| `TKO1344` | `spawn` of a procedure with a pointer parameter |
| `TKO1151`, `TKO1311` | a dropped `Result` and a delegate keeping a `byref` capture are errors, and `-Wno` does not silence them |
| runtime | array bounds, null pointers and signed overflow (errors 6, 7 and 20) are checked in every build, and a runtime error runs the cleanups, as [`-fcleanup-on-error`](../errors/handlers.md) does |

Widening is never refused: an `int32` into a `float64` or an `int64` passes.
A conversion inside a macro is judged by the file that defines the macro.

`#strict` covers the file it is written in, not the files that file
includes, so a header written for FreeBASIC stays one, and strict and
FreeBASIC files mix in one program. fbc does not know the directive. In a
file both compilers build, write it inside `#ifdef __TIKO_COMPILER__`.

```admonish warning title="Status in this version"
`#strict` arrives after tiko 0.2.0, the version these examples are checked
against, which refuses the directive.
```

### Activities

1. Fix `Mean` with `fix( )` instead of `cint( )`. Which scores give a
   different mean?
2. Add `#strict` to a program of your own. Which of its conversions were
   deliberate?
