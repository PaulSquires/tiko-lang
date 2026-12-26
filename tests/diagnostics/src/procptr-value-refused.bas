type T : x as long : a( 2 ) as long : end type
function f( ) as long : return 7 : end function
dim p as any ptr, q as long ptr, a( 2 ) as long, l as long, t_ as T
dim pfa( 2 ) as function( ) as long
p = procptr( a( 0 ) )
p = procptr( t_.a( 0 ) )
p = procptr( pfa( 0 ) )
p = procptr( ( a( 0 ) ) )
p = procptr( l + 1 )
p = procptr( -l )
p = procptr( *q )
p = procptr( q[ 0 ] )
p = procptr( len( "a" ) )
p = procptr( cast( any ptr, 0 ) )
p = procptr( procptr( f ) )
p = procptr( f( ) + 1 )
p = procptr( new T )
p = procptr( rnd( 1 ) )
p = procptr( a( 0 ), sub( ) )
print procptr( a( 0 ) )
