# Library demands: Hashable keys

The standard containers are generics, so they make demands of the types you
put in them. A `containers.Map( of K, V )` needs two things of its key type:
that two keys can be compared with `=`, and that a key can produce a hash.
Built-in types such as `int32` and `ustring` have both. Your own type supplies
them like this:

```tiko
{{#include ../../examples/generics/hashkey.tiko}}
```

**Output**

```text
{{#include ../../examples/generics/hashkey.out}}
```

`Cell` **extends `containers.Hashable`** and overrides its `HashOf( )`. The
map's code lives in the `std/containers` module and asks the key for its hash;
extending `Hashable` is how your type's hash becomes visible there. Inside the
override, `containers.HashOf( ... )` hashes each field.

`operator =` is not optional. The hash leads the map to the right bucket, and
equality decides which entry there is yours. Writing `Cell( 1, 1 )` a second
time finds the same entry, so the map still holds two cells.

A key type with `=` but no hash does not build:

```tiko
{{#include ../../examples/generics/nohash.tiko}}
```

```text
map.tiko(198,19): error TKO1266: hashvalue( ) cannot hash 'cell': it is not a built-in type, has no 'derive hash' and no HashOf( ) method
     |
 198 | return hashvalue( k ) * CONTAINERS_FIB_MULT
     |                   ^
nohash.tiko(12,14): note: in instantiation of 'map( of cell, ustring )'
     |
  12 | dim board as containers.Map( of Cell, ustring )
     |              ^
```

As on the [previous page](constraints.md), the error is reported inside the
generic, here in the container module's own source; the note under it names
the line of your program that asked for the map.

Key types for every container are covered in
[Custom keys](../containers/custom-keys.md).

### Activities

1. Add a `containers.Set( of Cell )` and add the same cell twice. What is its
   count?
2. Make `HashOf( )` return `0` for every cell. Does the program still work?
   What would that cost with a million cells?
