type T
  n as long
  a( 3 ) as long
  declare operator cast( ) as long
  declare operator [ ]( byval i as long ) byref as long
  declare const property Q( ) as long
  declare property Q( byval v as long )
  declare const sub M( )
end type
operator T.cast( ) as long : n += 1 : return n : end operator
operator T.[ ]( byval i as long ) byref as long : return a( i ) : end operator
property T.Q( ) as long : return n : end property
property T.Q( byval v as long ) : n = v : end property
type C2
  n as long
  declare const operator cast( ) as long
  declare const operator [ ]( byval i as long ) as long
end type
operator C2.cast( ) as long : return n : end operator
operator C2.[ ]( byval i as long ) as long : return i : end operator
type H : t as T : declare const sub M( ) : end type
sub TakeL( byval x as long ) : end sub
sub T.M( )
  dim as long x
  x = this
  x = this[ 1 ]
end sub
sub H.M( )
  dim as long x = t
end sub
sub U( byref c as const T, byval pc as const T ptr )
  dim as long x
  x = c
  x = *pc
  x = c + 1
  x = 1 - c
  TakeL( c )
  if c then x = 0
  x = c[ 1 ]
  x = c.Q
  c.Q = 5
end sub
dim as T v
dim as C2 v2
dim as const T k = v
dim as const C2 g = v2
dim as long x
dim as long x2 = k
x = g
x = g[ 1 ]
x = v
x = v[ 1 ]
v.Q = 5
x = *cptr( T ptr, @k )
