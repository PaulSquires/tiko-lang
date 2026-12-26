type tt : as long n : declare sub ms( ) : declare function mf( byval as long ) as long : declare property q( byval as long ) : end type
sub tt.ms( ) : end sub
function tt.mf( byval a as long ) as long : return a : end function
property tt.q( byval v as long ) : n = v : end property
sub sb( ) : end sub
function fn1( byval a as long ) as long : return a : end function
dim as tt t
dim as long l, a( 0 to 1 )
dim as sub( ) sp = @sb
dim as string s
dim v1 as typeof( nosuch )
dim v2 as typeof( sb )
dim v3 as typeof( sb( ) )
dim v4 as typeof( fn1 )
dim v5 as typeof( fn1( ) )
dim v6 as typeof( t.ms )
dim v7 as typeof( t.mf )
dim v8 as typeof( *l )
dim v9 as typeof( l[ 0 ] )
dim va as typeof( *s )
dim vb as typeof( a( ) )
dim vc as typeof( t.q )
dim vd as typeof( sp( ) )
dim ve as typeof( nosuch ) ptr
print sizeof( typeof( nosuch ) )
print cast( typeof( nosuch ), 1 )
