'' Each object is released once: a type that owns a buffer, copied from a const and from one that is not.
type M
  p as long ptr
  pad as longint
  pad2 as longint
  declare constructor( )
  declare constructor( byref r as const M )
  declare operator let( byref r as const M )
  declare destructor( )
end type
dim shared as long made, freed
constructor M( ) : p = new long( 7 ) : made += 1 : end constructor
constructor M( byref r as const M ) : p = new long( *r.p ) : made += 1 : end constructor
operator M.let( byref r as const M ) : *p = *r.p : end operator
destructor M( )
  if *p <> 7 then print "TWICE"
  *p = -1 : delete p : freed += 1
end destructor
type F : n as long : x as M : end type
sub f1( byval x as M ) : print *x.p; : end sub
function f2( byref r as const M ) as M : return r : end function
sub f3( byref r as const M )
  static s as M
  s = r : print *s.p;
end sub
dim shared as M g
sub T( byref c as const M )
  dim as M r
  dim as long one = 1
  dim as M a = c : print *a.p;
  a = c : g = c : f3( c ) : f1( c ) : f1( f2( c ) )
  dim as M b = f2( c ) : b = f2( c )
  dim as F h : h.x = c
  dim as const F ch = h
  dim as F h2 = ch : dim as M hx = ch.x : print *hx.p;
  dim as M e( 1 ) = { c, c } : e( 1 ) = c : print *e( 1 ).p;
  dim as M i = iif( one, c, r ) : print *i.p;
  dim as M j = iif( one, r, c ) : print *j.p;
  i = iif( one, c, r ) : i = iif( one, c, c ) : print *i.p;
  f1( iif( one, c, r ) ) : print *iif( one, r, c ).p
end sub
sub Main_( )
  dim as M v
  T( v )
  dim as const M c = v
  T( c )
  print *c.p; *v.p
end sub
Main_( )
print "live"; made - freed        '' the shared one and the static one
type S
  v as long
  declare constructor( )
  declare constructor( byref r as S )
  declare operator let( byref r as S )
  declare destructor( )
end type
constructor S( ) : v = 7 : end constructor
constructor S( byref r as S ) : v = r.v : r.v = 0 : end constructor
operator S.let( byref r as S ) : v = r.v : r.v = 0 : end operator
destructor S( ) : print "d"; v; : end destructor
sub s1( byval x as S ) : print "f"; x.v; : end sub
sub Steal( )                      '' a const keeps its value though the copy takes 'byref as S'
  dim as const S c = S( )
  dim as S a = c
  dim as S b : b = c
  s1( c )
  print c.v; a.v; b.v;
end sub
Steal( ) : print
type K                            '' the keyword CAST in a const method is not K's own operator
  v as long
  declare operator cast( ) as double
  declare const function N( ) as long
end type
operator K.cast( ) as double : return 1.5 : end operator
function K.N( ) as long : return cast( long, v ) + 1 : end function
dim as const K kk = ( 4 )
print "cast"; kk.N( )
