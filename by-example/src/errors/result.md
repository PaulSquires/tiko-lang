# Result

An [Optional](optional.md) says *that* there is no answer. Often the caller
also needs to know *why*, and that is `outcome.Result( of T, E )`: a `T` on
success, or an `E` that explains the failure.

```tiko
{{#include ../../examples/errors/result.tiko}}
```

**Output**

```text
{{#include ../../examples/errors/result.out}}
```

| Procedure or member | Does |
|---|---|
| `outcome.Ok( of T, E )( v )` | a success holding `v` |
| `outcome.Fail( of T, E )( why )` | a failure holding `why` |
| `r.IsOk( )` | whether it succeeded |
| `r.Value( )` | the value; a runtime error if it failed |
| `r.Failure( )` | the reason; a runtime error if it succeeded |
| `r.ValueOr( d )` | the value, or `d` on failure |

`Ok` and `Fail` each take only one of `T` and `E` as a parameter, so the
compiler cannot infer the other, and **both type arguments are always
written**. That is why the result type is named once, with
`type PortResult as outcome.Result( of int32, ustring )`, and the long
spelling appears only where a value is built.

**A new `Result` is a failure.** `dim unset as PortResult` reports
`IsOk( )` false. Code that forgets to set a `Result` cannot claim success by
accident. Because both slots always exist, `T` and `E` must each be a type
that can be created with no arguments.

Within that rule `E` can be any type. A `ustring` is enough to tell a person what went wrong;
a type with a code field lets a program branch on the reason.

### A result nobody checks

A `Result` used as a statement is a failure nobody hears about, and the
compiler says so:

```tiko
ParsePort( "80x" )                      '' the failure is lost
discard ParsePort( "8080" )             '' lost on purpose: no warning
print ParsePort( "443" ).ValueOr( 0 )
```

```text
save.tiko(13,1): warning TKO1151: the 'result( of int32, ustring )' that 'parseport( )' returns is discarded: check it, propagate it with '?', or write 'discard parseport( ... )'
     |
  13 | ParsePort( "80x" )                      '' the failure is lost
     | ^
```

The same holds for an `Optional`. `discard` in front of a call says the loss
is intended. A type of your own asks for the same treatment with `mustuse`:
after `type ParseError mustuse`, every function returning a `ParseError` warns
when its result is dropped. `-Wno-TKO1151` switches the warning off, except in
a [strict file](../building/strict.md), where it is an error.

```admonish warning title="Status in this version"
`TKO1151`, `discard` and `mustuse` arrive after tiko 0.2.0, which compiles the
first line above without a word and refuses the second.
```

### Activities

1. Give `ParsePort` a fourth failure: a port below 1024 is "reserved".
2. Replace the `ustring` failure with a `type PortError` holding an `enum`
   code and a message, and print a different line for each code.
