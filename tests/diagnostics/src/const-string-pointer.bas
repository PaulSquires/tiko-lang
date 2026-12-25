type T
  s as string
  z as zstring * 8
  w as wstring * 8
  a( 1 ) as string
  declare const sub M( )
  declare sub Vw( )
end type
sub TakeZ( byval p as zstring ptr ) : end sub
sub TakeC( byval p as const zstring ptr ) : end sub
sub T.M( )
  dim as zstring ptr p
  dim as ubyte ptr b
  dim as wstring ptr q
  dim as const zstring ptr cp
  p = strptr( s )
  p = sadd( s )
  b = @s[ 0 ]
  b = varptr( s[ 0 ] )
  p = strptr( a( 1 ) )
  p = @z
  q = @w
  TakeZ( strptr( s ) )
  dim as zstring ptr p2 = strptr( this.s )
  *strptr( s ) = "a"
  strptr( s )[ 0 ] = 65
  var v = strptr( s )
  ( *v )[ 0 ] = 65
  p = iif( len( s ), strptr( s ), p )
  dim as zstring ptr l( 1 ) = { strptr( s ), 0 }
  cp = strptr( s )
  TakeC( strptr( s ) )
  p = strptr( z )
  q = strptr( w )
  p = cptr( zstring ptr, strptr( s ) )
  print *strptr( s )
end sub
sub T.Vw( )
  dim as zstring ptr p = strptr( s )
  p = @z
  p = strptr( a( 1 ) )
end sub
sub U( byref c as const T, byref s as const string )
  dim as zstring ptr p
  p = strptr( c.s )
  p = sadd( c.a( 1 ) )
  p = @c.z
  p = strptr( s )
  p = strptr( c.z )
end sub
