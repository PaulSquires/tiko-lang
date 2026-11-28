'' A '( ... )' LIST INTO A TYPE THAT EXTENDS OBJECT. Measured on fbc 1.10.1: every list below
'' is error 7 ("Expected ')'"), the 'type( 1, 3 )' assignment error 99; the copies at the end
'' compile. tiko counted the vtable pointer as the first field: '( 1, 3 )' printed '3  0'.
type Loc extends object
    as long aisle, bin
    declare virtual function F( ) as long
end type
function Loc.F( ) as long
    return 0
end function
type Sub2 extends Loc
    as long shelf
end type
type Outer
    as Loc l
    as long z
end type
type Q
    as Loc l = ( 1, 3 )
end type
sub Take( byval p as Loc = ( 1, 3 ) )
end sub
function Make( ) as Loc
    return ( 1, 3 )
end function
dim as Loc k = ( 1, 3 )
dim shared as Loc ks = ( 1, 3 )
dim as Sub2 kd = ( 1, 3, 5 )
dim as Outer o = ( ( 1, 3 ), 5 )
dim as Outer of = ( 1, 3, 5 )
dim arr(0 to 1) as Loc = { ( 1, 3 ), ( 2, 4 ) }
k = type( 1, 3 )
Take( ( 1, 3 ) )
sub Statics( )
    static as Loc kt = ( 1, 3 )
end sub
dim as Loc k0
dim as Loc kc = ( k0 )
dim as Outer o0
dim as Outer oc = ( o0 )
