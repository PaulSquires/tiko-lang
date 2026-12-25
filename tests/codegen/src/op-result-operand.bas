'' WHERE A USER OPERATOR'S RESULT AND ITS OPERANDS MAY STAND: 'with', a procedure pointer operand, and a left
'' operand's number built into the other type. Output of fbc 1.10.1 and 1.20.
type PF as function( byval as long ) as long
type V
    a as long
    declare sub show( )
end type
sub V.show( ) : print "show"; a : end sub
operator -( byref x as V ) as V : return type<V>( -x.a ) : end operator
operator +( byref x as V, byref y as V ) as V : return type<V>( x.a + y.a ) : end operator
operator not( byref x as V ) byref as V : return x : end operator
type M
    n as long
end type
operator -( byref m1 as M, byval p as PF ) as long : return m1.n - p( 1 ) : end operator
operator -( byval p as PF, byref m1 as M ) as long : return p( 1 ) - m1.n : end operator
function f1( byval x as long ) as long : return x + 40 : end function
type C
    a as long
    declare operator cast( ) as long
end type
operator C.cast( ) as long : return a : end operator
type T
    n as long
    declare constructor( byval x as long )
    declare destructor( )
end type
constructor T( byval x as long ) : n = x : print "c"; x : end constructor
destructor T( ) : print "~"; n : end destructor
operator +( byref x as T, byref y as T ) as long : return x.n + y.n : end operator
operator =( byref x as T, byref y as T ) as boolean : return x.n = y.n : end operator
type D
    a as long
    declare operator cast( ) as long
    declare operator cast( ) as double
end type
operator D.cast( ) as long : return a : end operator
operator D.cast( ) as double : return a + 100.5 : end operator
sub part( )
    dim as V u = ( 3 ), w = ( 4 )
    with -u : print .a : .show( ) : end with
    with ( u + w ) : print .a : .a += 1 : print .a : end with
    with u + w : .show( ) : end with
    with not u : .a = 9 : end with
    print u.a
    dim as M mm = ( 100 )
    dim as PF p = @f1
    dim as const PF cp = @f1
    print mm - p; mm - cp; mm - @f1; cp - mm
    dim cc as C : cc.a = 4
    dim dd as D : dd.a = 8
    dim tt as T = T( 3 )
    print cc + tt
    if cc = tt then print "eq" else print "ne"
    print iif( cc = tt, 1, 2 )
    print ( cc + tt ) + 1
    print dd + tt
end sub
part( )
print "end"
