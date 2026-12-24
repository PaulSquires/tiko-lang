enum E : e1 = 1 : e2 = 2 : end enum
enum G : g1 = 1 : end enum
type P : v as long
  declare property q( ) as long : declare property q( byval x as E )
  declare property lone( byval x as E )
  declare property k( ) as long : declare property k( byval x as const E )
end type
property P.q( ) as long : return v : end property
property P.q( byval x as E ) : v = x : end property
property P.lone( byval x as E ) : v = x : end property
property P.k( ) as long : return v : end property
property P.k( byval x as const E ) : v = x : end property
type T : v as long : declare operator +=( byval x as E ) : declare operator let( byval x as E ) : end type
operator T.+=( byval x as E ) : v += x : end operator
operator T.let( byval x as E ) : v = x : end operator
operator +( byref l as T, byref r as T ) as T : return l : end operator
type C : z as long : declare operator cast( ) as E : end type
operator C.cast( ) as E : return e1 : end operator
type N : z as long : declare operator cast( ) as long : end type
operator N.cast( ) as long : return 7 : end operator
dim p1 as P, t1 as T, c1 as C, n1 as N, z as zstring * 8, l as long
dim zp as zstring ptr = @z
p1.q = 1
p1.q = g1
p1.q = e2 : p1.lone = 1 : p1.k = 1
t1 += 1
t1 += g1
t1 += e1
print c1 = g1
if c1 = g1 then print 1
print c1 = e1
( *zp ) = n1
( z ) = n1
( l ) = n1
let( l ) = n1
