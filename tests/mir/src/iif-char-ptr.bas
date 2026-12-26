'' 'iif( l, @z, @y )' OVER 'zstring * N' IS A PLAIN 'zstring ptr', so '*iif( l, @z, @z )' beside a number is
'' its first character. fbc 1.10.1 and 1.20 print the same; TKO0820 and TKO0655 here.
dim shared z as zstring * 4 = "A", l as long = 1, w as wstring * 4 = "B", y as zstring * 9 = "Y"
y[ 0 ] = 200
type T : z as zstring * 5 : end type
dim t_ as T : t_.z = "E"
dim p as zstring ptr = @z, q as wstring ptr = @w
print *iif( l, @z, @z ) + 1; 1 + *iif( l, @z, @z ); *iif( l, @z, @y ) * 2; *iif( l - 1, @z, @y ) * 2
print -*iif( l, @z, @z )
print *iif( l, p, @z ) + 1; *iif( l, @z, p ) + 1; *iif( l, @w, @w ) + 1; *iif( l, @w, q ) + 1; *iif( l, @t_.z, @z ) + 1
print *iif( l, @z, p ) = 65; *iif( l, @z, @z ) and 1; *iif( l, @z, @z ) + 1.5; *(iif( l, @z, @z )) + 1; abs( *iif( l, @z, @z ) )
print *iif( l, @z, @z ) & "x"; " "; *iif( l, @z, @z ); " "; iif( l, @z, @z )[ 0 ]; " "; *iif( l, @z, @z ) + "b"
print len( *iif( l, @z, @z ) ); sizeof( *iif( l, @z, @z ) ); *iif( l, @z, @z ) = "A"; *iif( l, @z, @z + 1 ) + 1
dim n as long = *iif( l, @z, @z ) : print n; : n = *iif( l, @z, @y ) : n += *iif( l, @y, @z ) : print n
if *iif( l, @z, @z ) then print "y"
dim s as string = *iif( l, @z, @y ) : print s
*iif( l, @z, @y ) = "Q" : print z : *iif( l, @z, @y ) = 70 : print z
