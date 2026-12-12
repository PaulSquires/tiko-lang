# JSON

JSON is the format programs and web services exchange: null, booleans,
numbers, strings, arrays and objects of named members. `std/json` reads it
into a tree of `JsonValue`s, and a lookup that finds nothing gives a null whose
`...Or` answers are your defaults, so a missing setting does not stop the
program.

```tiko
{{#include ../../examples/files/json.tiko}}
```

**Output**

```text
{{#include ../../examples/files/json.out}}
```

`ParseFile( path )` reads a file, `Parse( text )` reads text and
`ParseBytes( bytes )` reads UTF-8 bytes; each returns a `Result` whose value is
the root. `AtPointer( "/window/size/0" )` follows a JSON Pointer, a `/` before
each member name or array index, and returns an `Optional`. `IntOr( d )`,
`StringOr( d )`, `BoolOr( d )` and `FloatOr( d )` give the value, or `d` when it
is null or of another kind; `AsInt( )`, `AsString( )` and the rest return an
`Optional` instead.

Objects keep their members in the order the text wrote them, and so does the
writer. `SetKey`, `Push` and `RemoveKey` edit the tree, `ToJson( )` writes one
compact line (`WriteOptions.Indent` for more), and `WriteFile` writes the file
atomically.

The reader is strict: a repeated member name, a trailing comma, a comment or a
leading zero fails with a `JsonError` naming the line and column.
`ParseOptions` allows comments, trailing commas and repeated names one at a
time, for files people edit by hand.

A `derive fields` type maps to JSON without building a tree:

```tiko
{{#include ../../examples/files/json-types.tiko}}
```

**Output**

```text
{{#include ../../examples/files/json-types.out}}
```

`EncodeText( x, indent, naming )` writes each field as a member: a nested type
becomes an object, an `Array` an array. `DecodeText( text, x, naming )` reads
them back; a member that is missing or null leaves the field's initializer, and
a value of the wrong kind fails with the field's path, such as `main_window.width`.
`JSON_NAMES_SNAKE` and `JSON_NAMES_CAMEL` choose how field names are spelled.

### Activities

1. Change `"retries": 3` to `"retries": "3"` and see which default is printed.
2. Put `// a comment` on a line of its own in the settings file, and pass
   `ParseFile` a `json.ParseOptions` with `AllowComments = true`.
