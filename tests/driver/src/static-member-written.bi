'' ADR 0021 R2: one unit writes fbc's 'dim T.m', and the others' implicit definition stands
'' aside. Shared by static-member-written-a.tiko, -b.tiko and -c.tiko.
type Inner
    as int32 v
    static as int32 defaults               '' how many times Inner( ) ran -- itself type-defined
    declare constructor( )
    declare constructor( byval n as int32 )
    declare destructor( )
end type
type Holder
    as int32 dummy
    static as Inner i
end type
declare sub Bump( )
