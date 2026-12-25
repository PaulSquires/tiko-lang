'' A const number, enum or pointer for a parameter with no written BYVAL is passed by value: fbc's.
enum Color : red = 3 : end enum
type LP as int32 ptr
type Thing
    dim as int32 got
    declare constructor( )
    declare constructor( k as string, x as int32 )
    declare sub mt( x as int32 )
    declare static sub st( x as float64 )
    declare property pr( x as int32 )
    declare operator let( x as Color )
    declare operator +=( x as int32 )
    declare operator []( x as int32 ) as int32
end type
constructor Thing( ) : end constructor
constructor Thing( k as string, x as int32 ) : got = x : end constructor
sub Thing.mt( x as int32 ) : x += 1 : print x : end sub
sub Thing.st( x as float64 ) : print x : end sub
property Thing.pr( x as int32 ) : got = x : end property
operator Thing.let( x as Color ) : got = x : end operator
operator Thing.+=( x as int32 ) : got += x : end operator
operator Thing.[]( x as int32 ) as int32 : return x * 2 : end operator
operator -( byref th as Thing, x as int32 ) as int32 : return th.got - x : end operator
sub g( x as int32 ) : x += 1 : print x : end sub
sub gc( x as Color ) : print x : end sub
sub gp( x as int32 ptr ) : print *x : end sub
sub o overload( x as int32 ) : print "one" : end sub
sub o( x as int32, y as int32 ) : print "two" : end sub

dim as const int32 c = 5
dim as const float64 d = 2.5
dim as const Color e = red
dim as int32 n = 8
dim as const LP p = @n
g( c ) : g c : print c
gc( e ) : gp( p )
o( c ) : o( c, c )
dim pp as sub( x as int32 ) = @g
pp( c )
dim as Thing t
t.mt( c ) : Thing.st( d )
t.pr = c : print t.got
t += c : print t.got
print t[ c ]; t - c
t = e : print t.got
dim as Thing t2 = Thing( "", c ) : print t2.got
dim as Thing ptr t3 = new Thing( "", c ) : print t3->got : delete t3
print c
