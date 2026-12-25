type ul : as long x : declare operator cast( ) as long : end type
operator ul.cast( ) as long : return 67 : end operator
type ud : as long x : declare operator cast( ) as double : end type
operator ud.cast( ) as double : return 67.5 : end operator
type uf : as long x : declare operator cast( ) as single : end type
operator uf.cast( ) as single : return 68.25 : end operator
type us : as long x : declare operator cast( ) as string : end type
operator us.cast( ) as string : return "C" : end operator
type ls : as long x : declare operator cast( ) as long : declare operator cast( ) as string : end type
operator ls.cast( ) as long : return 2 : end operator
operator ls.cast( ) as string : return "ABC" : end operator
type lp : as long x : declare operator cast( ) as long : declare operator cast( ) as zstring ptr : end type
operator lp.cast( ) as long : return 65 : end operator
operator lp.cast( ) as zstring ptr : return 0 : end operator
type tb : as zstring * 4 z : end type
enum EE : e1 = 65 : e2 = 66 : end enum
dim shared as ul n
dim shared as ud d
dim shared as uf f
dim shared as us t
dim shared as ls b
dim shared as lp p
dim shared as EE e = e1

sub showRef( byref r as zstring )
    print ( r = e ); ( e2 > r ); ( r = n ); ( n > r ); ( r <= d ); ( r = t ); ( r = b ); ( r <> b ); ( r = p )
    print r + n; r + p; r * b; b - r; r mod b; " "; r + t; " "; r + b
end sub

scope       '' one character beside an enum and a record
    dim as zstring * 8 z = "ABC"
    dim as wstring * 8 w = wstr( "ABC" )
    dim as zstring ptr zp = @z
    dim as wstring ptr wp = @w
    dim byref r as zstring = z
    print ( *zp = e ); ( zp[1] = e ); ( e < zp[1] ); ( *wp = e ); ( *zp <> e2 )
    print ( *zp = n ); ( n > *zp ); ( zp[2] = n ); ( *zp < d ); ( *wp >= n ); ( *zp = p ); ( p = *wp )
    print ( zp[2] = t ); ( *zp = b ); ( b = *zp ); ( *wp = b )
    print *zp * b; b - *zp; *zp mod b; *zp \ b; ( *zp and b ); *zp shl b
    print ( r = e ); ( r = n ); ( r < n ); ( r = b ); r * b; r + n; r + p
    showRef( z )
    showRef( *zp )
end scope

scope       '' a float stored in one
    dim as zstring * 8 z = "ABC"
    dim as wstring * 8 w = wstr( "ABC" )
    dim as zstring ptr zp = @z
    dim as wstring ptr wp = @w
    dim byref r as zstring = z
    *zp = d : print z
    zp[1] = f : print z
    r = f : print z
    wp[2] = d : print str( w )
end scope

scope       '' a cast that is no variable's address still names a character
    dim as zstring * 8 z = "ABC"
    dim as zstring ptr zp = @z
    dim as tb u
    u.z = "ab"
    *cast( zstring ptr, zp ) += 1 : print z
    *cast( zstring ptr, @z ) = "x" : print z
    print *cast( const zstring ptr, @z ) + 1; " "; *cast( zstring ptr, @u.z ) + "c"
end scope

scope       '' the maths family
    dim as single s = 1
    dim as zstring * 4 z = "1"
    dim byref r as zstring = z
    print sizeof( atan2( s, 1 ) ); sizeof( atan2( s, s ) ); sizeof( atan2( 1, s ) ); sizeof( atan2( s, 1.0 ) ); sizeof( atan2( s, 1! ) )
    print sizeof( sin( s ) ); sizeof( sin( 1 ) ); sizeof( abs( s ) ); sizeof( exp( s ) )
    print sqr( r ); abs( r ); sgn( r ); int( r ); fix( r )
end scope

scope       '' a conversion that changes no bits has its operand's address, and a constant text one of its own
    dim as byte by = -1
    dim as long l = 5
    print *@cast( ubyte, by ); " "; (@cast( ulong, l ) = @l); " "; str( *@wstr( "ab" ) )
end scope
