'' A type copied only through 'byref as T' code must not have a CONST changed by it.
type A
  v as long
  declare constructor( ) : declare constructor( byref o as A ) : declare operator let( byref o as A )
end type
constructor A( ) : v = 1 : end constructor
constructor A( byref o as A ) : v = o.v + 50 : o.v = 99 : end constructor
operator A.let( byref o as A ) : v = o.v + 60 : o.v = 98 : end operator
type S : t as string : v as long : declare constructor( ) : declare constructor( byref o as S ) : declare operator let( byref o as S ) : end type
constructor S( ) : v = 1 : t = "ab" : end constructor
constructor S( byref o as S ) : v = 50 : o.v = 99 : end constructor
operator S.let( byref o as S ) : v = 60 : o.v = 98 : end operator
type M : a as A : end type
type Q
  v as long
  declare constructor( ) : declare constructor( byref o as Q ) : declare constructor( byref o as const Q )
  declare operator let( byref o as Q ) : declare operator let( byref o as const Q )
end type
constructor Q( ) : v = 1 : end constructor
constructor Q( byref o as Q ) : v = 50 : o.v = 99 : end constructor
constructor Q( byref o as const Q ) : v = o.v + 5 : end constructor
operator Q.let( byref o as Q ) : v = 60 : o.v = 98 : end operator
operator Q.let( byref o as const Q ) : v = o.v + 6 : end operator
function fa( byref c as const A ) as A : return c : end function
sub ba( byval w as A ) : print "byval"; w.v; : end sub
dim as const A c = A( )
dim as A a1 = c : print "dim"; a1.v; c.v
a1 = c : print "let"; a1.v; c.v
ba c : print c.v
a1.v = 0 : print "ret"; fa( c ).v; c.v
dim as A r( 1 ) = { c, c } : print "arr"; r( 0 ).v; r( 1 ).v; c.v
r( 1 ) = c : print "elem"; r( 1 ).v; c.v
dim as M m1 : m1.a = c : print "field"; m1.a.v; c.v
dim as const S cs = S( ) : dim as S s2 = cs : print "text "; s2.t; s2.v; cs.v
s2.t = "" : s2 = cs : print "text "; s2.t; s2.v; cs.v
dim as const Q cq = Q( ) : dim as Q q1 = cq : print "both"; q1.v; cq.v
q1 = cq : print "both"; q1.v; cq.v
dim as A n1 : dim as A n2 = n1 : print "var"; n2.v; n1.v

