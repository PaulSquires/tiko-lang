'' An array initializer over a UDT with no default constructor. fbc-modern 1.20 refuses it
'' (183), as it refuses 'dim as Named a(1)', when the list is SHORTER than the array -- the rest
'' would be default-constructed -- and, whatever its length, when the type is destroyed (a
'' destructor written, inherited, or implied by a string or dynamic-array field) and the
'' array is neither 'shared' nor 'static': in a procedure, a scope or at module level.
'' Refused: lines 37-44. Accepted: a full list over a type that is not destroyed (OBJECT-
'' derived included), a 'shared' or 'static' array, an array field, and a short list over a
'' type with a default constructor or none at all.
type Named
    as string k
    declare constructor( byval s as string )
    declare destructor( )
end type
constructor Named( byval s as string ) : k = s : end constructor
destructor Named( ) : end destructor
type HasDef
    as string k
    declare constructor( )
    declare constructor( byval s as string )
end type
constructor HasDef( ) : end constructor
constructor HasDef( byval s as string ) : k = s : end constructor
type Plain : as int32 v : end type
type Num
    as int32 v
    declare constructor( byval n as int32 )
end type
constructor Num( byval n as int32 ) : v = n : end constructor
type Obj extends object
    as int32 v
    declare constructor( byval n as int32 )
end type
constructor Obj( byval n as int32 ) : v = n : end constructor
type Hold : as Named f(0) = { "f" } : end type
dim as string g = "g"

dim as Named short1(2) = { g, g }
dim as Named row(1, 1) = { { g, g }, { g } }
dim as Named rows(1, 1) = { { g, g } }
dim as Named full(1) = { g, g }
dim as Named full2(1, 1) = { { g, g }, { g, g } }
sub InProc( ) : dim as Named p(0) = { "p" } : end sub
scope : dim as Named sc(0) = { "s" } : end scope
dim as Named arrow(0) => { "a" }
dim shared as Named sh(1) = { "a", "b" }
sub InStatic( ) : static as Named st(0) = { "t" } : end sub
dim as Num nm(1) = { 1, 2 }
dim as Obj ob(1) = { 1, 2 }
dim as Hold h
dim as HasDef hd(2) = { g }
dim as Plain pl(2) = { ( 1 ) }
