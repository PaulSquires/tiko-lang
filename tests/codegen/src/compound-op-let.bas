'' 'x op= v' with no 'operator op=' of x's type that takes v: the binary operator, its result
'' assigned by 'let', and x's place taken once.
enum E : e0 : e1 : e2 : end enum
type A : z as long : declare operator let( byval x as long ) : end type
operator A.let( byval x as long ) : z = x : end operator
operator +( byref l as A, byval r as long ) as long : return l.z + r * 10 : end operator
operator -( byref l as A, byval r as long ) as long : return l.z - r : end operator
operator *( byref l as A, byval r as long ) as long : return l.z * r : end operator
operator mod( byref l as A, byval r as long ) as long : return l.z mod r : end operator
operator shl( byref l as A, byval r as long ) as long : return l.z shl r : end operator
type G : z as long : declare operator let( byval x as long ) : declare operator +=( byval x as E ) : end type
operator G.let( byval x as long ) : z = x : end operator
operator G.+=( byval x as E ) : z = 1000 + x : end operator
operator +( byref l as G, byval r as long ) as long : return l.z + r * 10 : end operator
type S : t as string : declare operator let( byref x as string ) : end type
operator S.let( byref x as string ) : t = x : end operator
operator +( byref l as S, byval r as long ) as string : return l.t & "+" & r : end operator
type H : m as A : end type
dim shared aa( 0 to 3 ) as A, a1 as A, cnt as long
function f( ) as long : cnt += 1 : return cnt : end function
function rf( ) byref as A : cnt += 1 : return a1 : end function
dim h1 as H, g1 as G, s1 as S, p as A ptr = @a1, i as long = 2
a1 = 1 : a1 += i : print a1.z;
a1 -= 1 : print a1.z; : a1 *= 3 : print a1.z; : a1 mod= 7 : print a1.z; : a1 shl= 2 : print a1.z
aa( f( ) ) += 2 : print aa( 1 ).z; aa( 2 ).z; cnt
rf( ) += 1 : print a1.z; cnt
*p += 1 : print a1.z; : p[0] += 1 : print a1.z
h1.m += 5 : with h1 : .m += 1 : end with : print h1.m.z
g1 = 1 : g1 += 2 : print g1.z; : g1 += e2 : print g1.z
s1 = "a" : s1 += 3 : s1 += 4 : print s1.t
