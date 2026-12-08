'' Check's coercion record (REPORT-0.2.0 roadmap item 2): every value given a UDT target, and
'' '@f' given a procedure-pointer target, gets the conversion Check chose -- read by lowering.
type W
    as long v
    declare constructor( byval x as long )
    declare constructor( byval x as double )
    declare constructor( byref x as W )
    declare constructor( )
end type
constructor W( byval x as long ) : v = 1 : end constructor
constructor W( byval x as double ) : v = 2 : end constructor
constructor W( byref x as W ) : v = x.v + 10 : end constructor
constructor W( ) : v = 0 : end constructor
operator + ( byref l as W, byref r as W ) as long : return l.v * 100 + r.v : end operator

type D extends W
    declare constructor( )
end type
constructor D( ) : base( 5 ) : end constructor

type T2 : as long k : end type
type S
    as long k
    declare operator cast( ) as T2
end type
operator S.cast( ) as T2 : dim as T2 t : t.k = k + 1 : return t : end operator

sub take( byval p as W ) : print "take"; p.v : end sub
sub takeRef( byref q as T2 ) : print "takeRef"; q.k : end sub
sub dflt( byval p as W = 2.5 ) : print "dflt"; p.v : end sub
function mk( ) as W
    return 7
end function
function up( byref dd as D ) as W
    return dd
end function

dim as W a = 2.5
take( 3 )
dim as S s1 : s1.k = 40
takeRef( s1 )
dflt( )
dim as W arr( 0 to 1 ) = { 4, 4.5 }
print "sum"; a + 9
dim as D d1
print a.v, mk( ).v, up( d1 ).v, arr( 0 ).v, arr( 1 ).v
sub f overload( byval x as long ) : end sub
sub f overload( byval x as double ) : end sub
dim as sub( byval as double ) pf = @f
