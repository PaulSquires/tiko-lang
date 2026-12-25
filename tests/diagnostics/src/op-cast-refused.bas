type K : n as long : declare operator cast( ) as long : end type
operator K.cast( ) as long : return n : end operator
type N : n as long : end type
type Pair : n as long : end type
type T
    z as long
    declare operator []( byval x as long ) as long
    declare property g( ) as long
    declare property g( byval x as long )
    declare property s( byval x as string )
    declare property h( ) as string
    declare property h( byval x as string )
end type
operator T.[]( byval x as long ) as long : return x : end operator
property T.g( ) as long : return z : end property
property T.g( byval x as long ) : z = x : end property
property T.s( byval x as string ) : z = len( x ) : end property
property T.h( ) as string : return "" : end property
property T.h( byval x as string ) : z = len( x ) : end property
operator *( byref a as T, byval x as long ) as long : return x : end operator
operator =( byref a as T, byval x as long ) as long : return x : end operator
type S : z as long : declare operator []( byref x as string ) as long : end type
operator S.[]( byref x as string ) as long : return len( x ) : end operator
type Z : z as long : declare operator []( byref x as Pair ) as long : end type
operator Z.[]( byref x as Pair ) as long : return x.n : end operator
type L : z as long : declare operator let( byval x as long ) : end type
operator L.let( byval x as long ) : z = x : end operator
operator +( byref a as L, byval x as long ) as string : return "7" : end operator
type M : z as long : declare constructor( ) : declare constructor( byval x as long ) : end type
constructor M( ) : end constructor
constructor M( byval x as long ) : z = x : end constructor
operator +( byref a as M, byval x as long ) as long : return x : end operator
sub zs( byref x as zstring ) : end sub
dim t1 as T, k1 as K, n1 as N, s1 as S, z1 as Z, l1 as L, m1 as M, i as long, r as long
r = t1 * k1
r = t1[ k1 ]
r = s1[ k1 ]
r = s1[ n1 ]
r = z1[ i ]
t1.g = k1
t1.s = k1
t1.h = i
r = ( t1 = @i )
l1 += 1
m1 += 1
zs( k1 )
type X : s as string : declare constructor( ) : declare constructor( byref v as zstring ) : end type
constructor X( ) : end constructor
constructor X( byref v as zstring ) : s = v : end constructor
dim x1 as X, fz as zstring * 8, fw as wstring * 8, fs as string * 8
x1 = "ab"
x1 = fz
x1 = fw
x1 = fs
