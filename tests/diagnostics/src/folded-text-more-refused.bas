type us : x as long : declare operator cast( ) as string : end type
operator us.cast( ) as string : return "x" : end operator
dim shared gz as zstring * 8 = "ABC", ga( 2 ) as zstring * 8
dim z as zstring * 8 = "ABC", w as wstring * 8 = "ABC", cz as const zstring * 8 = "ABC", v as us
dim ub( 7 ) as ubyte, l as long, s as string = "S", wp as wstring ptr = @w
if *cast( zstring ptr, @gz + 1 ) then print 1
while *cast( zstring ptr, @ga( 1 ) ) : exit while : wend
do until ( @gz )[ 1 ] : loop
print iif( *( @gz + 1 ), 1, 2 )
if peek( zstring, @gz + 1 ) then print 1
if peek( zstring, @z ) then print 1
print peek( zstring, @z ) + 1
print -peek( wstring, @w )
print sin( peek( zstring, @z ) )
l = peek( zstring, @z )
peek( zstring, @z ) = 81
print peek( const zstring, @z ) = 65
print *cast( const zstring ptr, @ub( 0 ) ) + 1
print *cast( const zstring ptr, @cz ) + 1
if *cast( const zstring ptr, @ub( 0 ) ) then print 1
print *wp & "a" & v
print "a" & 1 & w & v
print ( s & *wp ) & v
print ucase( w & "a" ) & v
s = w & "a" & v
w &= v
