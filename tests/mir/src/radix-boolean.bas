'' HEX, OCT AND BIN OF A BOOLEAN are of the byte it is: -1 for true. fbc 1.10.1 and 1.20 print the same.
dim b as boolean = true, f as boolean = false, a( 1 ) as boolean = { true, false }
print hex( b ); " "; oct( b ); " "; bin( b ); " "; str( whex( b ) ); " "; str( woct( b ) ); " "; str( wbin( b ) )
print hex( f ); " "; oct( f ); " "; bin( f ); " "; str( whex( f ) ); " "; hex( f, 3 )
print hex( b, 1 ); " "; hex( b, 4 ); " "; oct( b, 4 ); " "; bin( b, 4 ); " "; str( whex( b, 4 ) ); " "; str( wbin( b, 12 ) ); " "; hex( b, 20 )
const c as boolean = true
print hex( true ); " "; hex( c ); " "; bin( c, 9 ); " "; hex( false )
type T : b as boolean : bf : 1 as boolean : end type
dim t_ as T : t_.b = true : t_.bf = true
function fb( ) as boolean : return true : end function
sub s( byref r as boolean, byval v as boolean ) : print hex( r ); " "; hex( v ) : end sub
s b, true
print hex( a( 0 ) ); " "; hex( t_.b ); " "; hex( t_.bf ); " "; hex( fb( ) ); " "; hex( *@b ); " "; hex( (b) )
print hex( cbool( 5 ) ); " "; hex( cbyte( b ) ); " "; hex( clng( b ) )
'' A 'const boolean' place is 1: fbc's test for a boolean misses the const.
dim cb as const boolean = true, p as const boolean ptr = @b
sub k( byref r as const boolean, byval v as const boolean ) : print hex( r ); " "; hex( v ); " "; oct( r, 4 ) : end sub
print hex( cb ); " "; bin( cb, 4 ); " "; hex( *p ); " "; hex( p[ 0 ] ) : k b, b
