'' ADR 0021: static members the TYPE defines -- no 'dim T.m' anywhere. Shared by
'' static-member-implicit-a.tiko and static-member-implicit-b.tiko.
type Inner
    as int32 v
    declare constructor( )
    declare constructor( byval n as int32 )
    declare destructor( )
end type
type Holder
    as int32 dummy
    static as Inner plain                  '' default-constructed, once for the program
    static as Inner named = Inner( 9 )     '' an initialiser in the type
    static as Inner conv = 3               '' ...that converts
    static as int32 made = 5               '' a constant: weak data
    static as int32 arr( 1 to 3 ) = { 7, 8, 9 }
    declare static property Box as Inner get, set
end type
declare sub Bump( )
