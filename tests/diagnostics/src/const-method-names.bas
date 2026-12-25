type B
  n as long
  declare sub BW( )
  declare const sub BC( )
end type
sub B.BW( ) : n = 1 : end sub
sub B.BC( ) : print n : end sub
type T extends B
  declare sub W( )
  declare sub W2( byval x as long )
  declare function F( ) as long
  declare const function G( ) as long
  declare static sub S( )
  declare const sub M( )
end type
sub T.W( ) : n = 5 : end sub
sub T.W2( byval x as long ) : n = x : end sub
function T.F( ) as long : n += 1 : return n : end function
function T.G( ) as long : return n : end function
sub T.S( ) : end sub
sub T.M( )
  W
  W( )
  this.W
  this.W( )
  W2 3
  W2( 3 )
  dim as long x = F
  x = F( )
  x = this.F
  print F
  x = G
  x = this.G( )
  S
  BC
  base.BC( )
  dim as T t
  t.W( )
end sub
dim as T v
v.W( )
