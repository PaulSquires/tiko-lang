type V : x as long : end type
type UV : z as long : declare operator cast( ) as V : end type
operator UV.cast( ) as V : return type<V>( 7 ) : end operator
type L extends object : v as long : declare operator cast( ) as long : end type
operator L.cast( ) as long : return 4 : end operator
type D extends L : y as long : end type
type Z : s as zstring * 8 : declare operator cast( ) byref as zstring : end type
operator Z.cast( ) byref as zstring : return s : end operator
type F : v as long : declare operator cast( ) as double : end type
operator F.cast( ) as double : return 2.5 : end operator
enum E : e1 = 1 : end enum
type C : v as long : declare operator cast( ) as E : end type
operator C.cast( ) as E : return e1 : end operator
dim k as long, p as long ptr = @k, b as ubyte, s as string
dim u as UV, l1 as L, d1 as D, z1 as Z, f1 as F, c1 as C
swap k, l1
swap k, c1
if d1 andalso d1 then print 1
print cbool( d1 )
print iif( c1, 1, 2 )
poke b, l1
poke k, 5
k = peek( k )
k = u
k = d1
k = z1
print -u
print u and 1
p = p + f1
for i as long = u to 5 : next
for i as long = 1 to d1 : next
print chr( "a" )
print chr( s )
