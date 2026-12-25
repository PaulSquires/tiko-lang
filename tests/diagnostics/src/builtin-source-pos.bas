type Bare : n as long : end type
dim e as Bare, s as string, x as long
x = lobyte( e )
x = hibyte( e )
x = loword( e )
x = hiword( e )
redim r1( s ) as long
redim r2( 1 to s ) as long
redim r3( e ) as long
dim d1( s ) as long
