'' An array initializer SHORTER than the array leaves the rest to the element's default
'' constructor. Over a UDT that has none, fbc-modern 1.20 refuses it (183), as it refuses
'' 'dim as Named a(1)'. tiko built the listed elements only, and destroyed the rest too.
'' Refused: lines 23-25 (a short list, a short row, too few rows). Accepted: a full list,
'' and a short one over a type with a default constructor or none at all.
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
type Plain : as long v : end type
dim as string g = "g"

dim as Named short1(2) = { g, g }
dim as Named row(1, 1) = { { g, g }, { g } }
dim as Named rows(1, 1) = { { g, g } }
dim as Named full(1) = { g, g }
dim as Named full2(1, 1) = { { g, g }, { g, g } }
dim as HasDef hd(2) = { g }
dim as Plain pl(2) = { ( 1 ) }
