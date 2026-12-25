'' A cast to exactly the parameter's type: a property with one accessor takes it, and so does a
'' pointer less a type that casts to one.
type K : n as long : declare operator cast( ) as long : end type
operator K.cast( ) as long : return n : end operator
type P : p as long ptr : declare operator cast( ) as long ptr : end type
operator P.cast( ) as long ptr : return p : end operator
type Pair : n as long : end type
type KQ : n as long : declare operator cast( ) as Pair : end type
operator KQ.cast( ) as Pair : dim r as Pair : r.n = n : return r : end operator
type T
    z as long
    declare property q( byval x as long )
    declare property r( byval i as long, byval x as long )
    declare property g( ) as long
    declare property g( byval x as double )
    declare property h( byval i as Pair, byval x as long )
    declare operator +=( byval x as Pair )
end type
property T.q( byval x as long ) : z = x : end property
property T.r( byval i as long, byval x as long ) : z = i * 10 + x : end property
property T.g( ) as long : return z : end property
property T.g( byval x as double ) : z = x * 100 : end property
property T.h( byval i as Pair, byval x as long ) : z = i.n * 1000 + x : end property
operator T.+=( byval x as Pair ) : z += x.n : end operator
dim t1 as T, u as K, kq1 as KQ : u.n = 5 : kq1.n = 6
t1.q = u : print t1.z
t1.r( u ) = 1 : print t1.z
t1.r( 1 ) = u : print t1.z
t1.g = u : print t1.g
t1.h( kq1 ) = 2 : print t1.z
t1 += kq1 : print t1.z
dim ar( 0 to 3 ) as long, pu as P, pl as long ptr = @ar( 3 )
pu.p = @ar( 1 )
print pl - pu; pu - pl
