'' A PROPERTY RETURNING 'byref' TEXT ANSWERS THE OBJECT'S OWN TEXT, read, written, indexed, swapped, passed
'' on and pointed at. tiko crashed or wrote to a copy. fbc 1.10.1 and 1.20 print the same.
type Txt
    s as string
    z as zstring * 16
    w as wstring * 16
    declare property ps( ) byref as string
    declare property pz( ) byref as zstring
    declare property pw( ) byref as wstring
    declare property ix( byval i as long ) byref as string
    declare property iz( byval i as long ) byref as zstring
    declare sub inside( )
end type
property Txt.ps( ) byref as string : return s : end property
property Txt.pz( ) byref as zstring : return z : end property
property Txt.pw( ) byref as wstring : return w : end property
property Txt.ix( byval i as long ) byref as string : return s : end property
property Txt.iz( byval i as long ) byref as zstring : return z : end property
sub Txt.inside( )
    print "in "; ps; " "; len( pz ); " "; str( pw )
    ps[ 0 ] = asc( "I" )
end sub
sub take( byref x as string ) : x += "+" : end sub
sub show( byval x as const zstring ptr ) : print "z:"; *x : end sub
sub part( )
    static t as Txt
    dim as Txt ptr tp = @t
    dim s2 as string = "two"
    t.s = "abc" : t.z = "xyz" : t.w = "wide"
    print t.ps; " "; t.pz; " "; str( t.pw ); " "; t.ix( 1 ); " "; t.iz( 1 )
    print len( t.ps ); len( t.pz ); len( t.pw ); len( t.ix( 1 ) )
    print left( t.ps, 2 ); mid( t.pz, 2 ); str( ucase( t.pw ) ); t.ps + t.pz
    t.ps[ 0 ] = asc( "A" )
    t.pz[ 1 ] = asc( "Y" )
    t.pw[ 2 ] = asc( "D" )
    tp->ix( 1 )[ 1 ] = asc( "B" )
    print t.s; " "; t.z; " "; str( t.w )
    print t.ps[ 2 ]; t.pz[ 0 ]; t.pw[ 0 ]
    t.ps &= "d"
    t.ix( 1 ) += "e"
    print t.s
    take( t.ps )
    take( tp->ix( 1 ) )
    print t.s
    show( t.pz )
    show( t.iz( 1 ) )
    swap t.ps, s2
    print t.s; " "; s2
    print @t.ps = @t.s; @t.pz = @t.z
    ( t.ps ) = "written"
    print t.s; len( t.s )
    t.inside( )
    print t.s
    dim c as string = t.ps
    t.ps[ 0 ] = asc( "W" )
    print c; " "; t.s
end sub
part( )
print "end"
