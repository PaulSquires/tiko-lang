type tb : as long x : end type
type td extends tb : as long y : end type
type ug : as long x : declare operator cast( ) as long ptr : end type
operator ug.cast( ) as long ptr : return @x : end operator
type uz : as zstring * 4 z : declare operator cast( ) as zstring ptr : end type
operator uz.cast( ) as zstring ptr : return @z : end operator
type us : as long x : declare operator cast( ) as string : end type
operator us.cast( ) as string : return "us" & x : end operator
type h : as long n : declare constructor( ) : declare constructor( byval as long ) : end type
constructor h( ) : end constructor
constructor h( byval v as long ) : n = v : end constructor
type k : as long m : declare constructor( ) : declare constructor( byref as h ) : end type
constructor k( ) : end constructor
constructor k( byref v as h ) : m = v.n : end constructor
type kc : as long m : declare constructor( byref as const h ) : end type
constructor kc( byref v as const h ) : m = v.n : end constructor
type tt : as long n : declare property br( ) byref as long : declare property p( byval as long ) : end type
property tt.br( ) byref as long : return n : end property
property tt.p( byval v as long ) : n = v : end property
function fn( ) as short : return 1 : end function
function fd( byval a as long = 1 ) as short : return a : end function

dim as zstring * 8 z = "ABC"
dim as string s = "hey"
dim as long i = 1
'' A character, not a text.
print ( @z )[ i ] + 1
var p = @z
print *p + 1; p[ i ] + 1
print *cast( zstring ptr, @z + i ) + 1
if *p then print "char"
print *cast( zstring ptr, @z ) & "!"; " "; *strptr( s )
'' Only measured.
print sizeof( @strptr( s ) ); sizeof( typeof( fn ) ); sizeof( typeof( fn( ) ) ); sizeof( typeof( fd ) )
dim as typeof( z ) z2 = "xyz"
print z2
dim as ug g
g.x = 7
print *cast( long ptr, g )
dim as any ptr ap = g
print ap = @g.x
dim as uz u
u.z = "zz"
dim as zstring * 4 z4 = u
print z4
dim as us t
print len( t & wstr( "w" ) )
dim as string * 4 fs = t
print asc( fs, 1 )
dim as k k1 = k( 5 )
print k1.m; type<kc>( 6 ).m
dim as tt o
o.p = 3
( o.br ) += 4
print o.n
