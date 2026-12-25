'' 't.r( i ) = v' takes the setter's index, whatever the getter's is.
enum Color : red = 3 : end enum
type Thing
    dim as int32 z
    declare property r( byref k as zstring ) as int32
    declare property r( byval i as int32, byref v as zstring )
    declare property q( byref k as string ) as int32
    declare property q( byval i as float64, byval v as int32 )
    declare property c( byref k as string ) as int32
    declare property c( byval i as Color, byref v as string )
end type
property Thing.r( byref k as zstring ) as int32 : print "get " & k; : return 7 : end property
property Thing.r( byval i as int32, byref v as zstring ) : print "set"; i; " "; v : end property
property Thing.q( byref k as string ) as int32 : print "get " & k; : return 8 : end property
property Thing.q( byval i as float64, byval v as int32 ) : print "set"; i; v : end property
property Thing.c( byref k as string ) as int32 : print "get " & k; : return 9 : end property
property Thing.c( byval i as Color, byref v as string ) : print "set"; i; " "; v : end property
dim as Thing t
dim as int32 n = 6
dim as Color e = red
t.r( 3 ) = "ab" : t.r( n ) = "cd" : t.r( e ) = "ef" : print t.r( "k" )
t.q( 3 ) = 4 : t.q( n ) = 5 : t.q( e ) = 6 : print t.q( "k" )
t.c( red ) = "gh" : t.c( e ) = "ij" : print t.c( "k" )
