# Parsing arguments

`os.Args( )` hands over the arguments; `std/cli` says what they mean. Declare the
flags, options and positionals once, and the parser checks the command line,
converts the values and writes `--help` from the same declaration.

```tiko
{{#include ../../examples/process/cli.tiko}}
```

Run as `cli -vv --level=3 -x "*.tmp" notes.txt "my todo.txt"`:

**Output**

```text
{{#include ../../examples/process/cli.out}}
```

| Declare | Takes | Read with |
|---|---|---|
| `AddFlag( long, short, help )` | `--quiet`, `-q`; `.AsCount( )` for `-vvv` | `GetBool`, `GetCount` |
| `AddOption( long, short, value, help )` | `--level 3`, `--level=3`, `-l3`, `-l 3` | `GetString`, `GetInt`, `GetFloat` |
| `AddPositional( name, help )` | `notes.txt` | the same, or `GetList` with `.Many( )` |
| `AddCommand( name, about )` | `build ...`: a parser of its own | `CommandName( )`, `SubArgs( )` |

Each `Add` returns the new spec for its modifiers: `AsInt( default )`,
`AsFloat`, `AsChoice( "a|b" )`, `Required`, `Many`, `Default`, `Range( lo, hi )`,
`Negatable` (for `--no-color`), `Hidden`, and `Env( "VAR" )`, which reads the
value from a variable when it is not on the command line. Short flags bundle
(`-vv`, `-vl3`), options and positionals can come in any order, and everything
after `--` is positional.

`Has( name )` tells a value that was given from one that came from the default:
`level` was given, `mode` was not.

`ParseOrExit` behaves like any command-line tool: `--help` and `--version` print
and exit with 0, and a mistake prints the message and the usage line to stderr
and exits with 2. To handle a mistake yourself, call `ParseArgs`, which returns
a `Result`:

```tiko
{{#include ../../examples/process/cli-help.tiko}}
```

**Output**

```text
{{#include ../../examples/process/cli-help.out}}
```

A command takes every argument after its name, so `-q` goes before `build`.
A typo one or two letters away gets a suggestion. Asking for a name that was never
declared, or reading an `Int` with `GetString`, is runtime error 1: it is a mistake in
the program, not in the command line.

### Activities

1. Run `cli` with no arguments, then with `--level 12`, and read what it prints on stderr.
2. Make `--mode` read `PACK_MODE` with `.Env( "PACK_MODE" )`, and check that the
   command line still wins.
