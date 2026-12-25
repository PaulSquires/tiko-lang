dim as zstring * 8 z = "ABC"
dim as long l
dim as string s
dim as typeof( @@z ) a
print sizeof( @@l )
print len( @varptr( l ) )
print ( @@z ) <> 0
print varptr( @z )
print @( l + 1 )
print @len( s )
print sizeof( @cast( long ptr, 0 ) )
print sizeof( @iif( l, l, l ) )
print @ucase( s )
print @( s + "a" )
print varptr( 5 )
print @5
sub s( byref a as long, byval b as long )
    print @( @a ) <> 0
    print @( @b ) <> 0
    print @( @( @a ) ) <> 0
end sub
