dim s as string, w as wstring * 20, z as zstring * 20, f as string * 17, a( 3 ) as zstring * 5
type B : x as long : end type
type D extends B : y as long : end type
#print typeof( strptr( s ) )
#print typeof( strptr( w ) )
#print typeof( strptr( z ) )
#print typeof( strptr( f ) )
#print typeof( @w )
#print typeof( @z )
#print typeof( @f )
#print typeof( @a( 0 ) )
#print typeof( D.x )
#if typeof( @z ) = typeof( zstring ptr )
#print yes
#endif
#if typeof( strptr( s ) ) = typeof( zstring const ptr )
#print yes too
#endif
