'' A TYPE CASTING ONLY TO BOOLEAN, OR ONLY TO AN ENUM, IS NO NUMBER; nor is a boolean. fbc's 20, 24, 99, 181.
enum E : e1 : e2 : end enum
type T : v as long : declare operator cast( ) as boolean : end type
operator T.cast( ) as boolean : return v <> 0 : end operator
type C : v as long : declare operator cast( ) as E : end type
operator C.cast( ) as E : return e2 : end operator
type U : v as long : declare operator cast( ) as long : end type
operator U.cast( ) as long : return v : end operator
type V : v as long : end type
operator +( byref a as V, byval x as E ) as long : return 1 : end operator
dim as V v1 : dim as T t1, t2 : dim as C c1 : dim as U u1
dim as long k : dim as boolean b : dim as double d
print t1 + t2                                     '' 13
print t1 + 1                                      '' 14
print 1 - t1                                      '' 15
print t1 shl 1                                    '' 16
print t1 < t2                                     '' 17
print u1 * b                                      '' 18
print -t1                                         '' 19
print abs( t1 )                                   '' 20
print sqr( t1 )                                   '' 21
print c1 = 1                                      '' 22
print c1 + 1                                      '' 23
print -c1                                         '' 24
print cbool( u1 )                                 '' 25
k += t1                                           '' 26
k -= b                                            '' 27
b += 1                                            '' 28
k += c1                                           '' 29
k = c1                                            '' 30
if c1 then print 1                                '' 31
print v1 + 1                                      '' 32
print v1 + e1; t1 = t2; t1 = 1; t1 and 1; not t1; cbool( t1 ); c1 = e1; u1 + 1; -u1; abs( u1 )
k = t1 : k = u1 : k += u1 : k and= t1 : if t1 then print 1
