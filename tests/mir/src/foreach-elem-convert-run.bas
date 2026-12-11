'' 'for each x as T' CONVERTS the element, as 'dim as T x = element' does. Over an iterator
'' nothing converted: an int32 Value( ) into a float64 variable was TKO0993 from the verifier,
'' and into a narrower uint8 it was TKO0993 too. fbc-modern 1.20 prints the same: 3.5 4, 15,
'' 255, 1, and 3.5 4 over the array.
type IntIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) as int32
    declare sub MoveNext( )
end type
function IntIt.IsValid( ) as boolean
    return this.i < 2
end function
function IntIt.Value( ) as int32
    return iif( this.i = 0, 7, 8 )
end function
sub IntIt.MoveNext( )
    this.i += 1
end sub
type Ints : as int32 u : declare function GetIterator( ) as IntIt : end type
function Ints.GetIterator( ) as IntIt : dim r as IntIt : return r : end function

type NegIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) as int32
    declare sub MoveNext( )
end type
function NegIt.IsValid( ) as boolean
    return this.i < 2
end function
function NegIt.Value( ) as int32
    return iif( this.i = 0, -1, 257 )
end function
sub NegIt.MoveNext( )
    this.i += 1
end sub
type Negs : as int32 u : declare function GetIterator( ) as NegIt : end type
function Negs.GetIterator( ) as NegIt : dim r as NegIt : return r : end function

dim as Ints xs
dim as Negs ns
for each d as float64 in xs
    print d / 2;
next
print
dim as int64 total = 0
for each w as int64 in xs
    total += w
next
print total
for each b as uint8 in ns
    print b
next
dim as int32 a(1) = {7, 8}
for each f as float64 in a
    print f / 2;
next
print
