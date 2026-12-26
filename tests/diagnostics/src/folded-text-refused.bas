type tt : as long n : as zstring * 4 z : end type
type u0 : as long x : end type
dim shared as zstring * 8 gz = "ABC"
static as zstring * 8 sz = "ABC"
dim as zstring * 8 z = "ABC"
dim as wstring * 8 w = "ABC"
dim as tt t
dim as u0 o
dim as long l
if *cast( zstring ptr, @z ) then l = 1
while *cast( zstring ptr, @t.z ) : l = 2 : wend
l = iif( *cast( zstring ptr, @z ), 1, 2 )
l = -*cast( zstring ptr, @z )
l = not *cast( zstring ptr, @z )
l = *cast( zstring ptr, @t.z ) + 1
l = cptr( zstring ptr, @z )[ 0 ] + 1
l = *cast( wstring ptr, @w ) * 2
l = *cast( zstring ptr, @t + 4 ) + 1
l = *cast( zstring ptr, @gz ) + 1
l = *cast( zstring ptr, @sz ) + 1
l = *strptr( z ) + 1
l = abs( *cast( zstring ptr, @z ) )
l = *cast( zstring ptr, @z )
