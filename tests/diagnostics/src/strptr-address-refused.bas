type tt : as string s : as zstring * 4 z : declare sub m( ) : end type
dim as string s = "a"
dim as zstring * 4 z = "b"
dim as long l, a( 0 to 1 )
dim as any ptr p
p = @strptr( s )
p = @( strptr( s ) )
p = @sadd( s )
p = @strptr( z )
p = varptr( strptr( s ) )
print strptr( l )
print strptr( 5 )
print strptr( s = s )
print strptr( s[ 0 ] )
print strptr( @s )
print @a <> 0
print varptr( a ) <> 0
sub tt.m( )
    dim as any ptr q = @strptr( z )
end sub
