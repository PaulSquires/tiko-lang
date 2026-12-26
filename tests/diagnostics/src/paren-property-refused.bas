type tt
    as long n
    as long a( 0 to 1 )
    declare property p( ) as long
    declare property p( byval as long )
    declare property s( ) as string
    declare property s( byref as string )
    declare property i( byval as long ) as long
    declare property i( byval as long, byval as long )
    declare property so( byval as long )
    declare property br( ) byref as long
    declare sub m( )
end type
property tt.p( ) as long : return n : end property
property tt.p( byval v as long ) : n = v : end property
property tt.s( ) as string : return "" : end property
property tt.s( byref v as string ) : n = len( v ) : end property
property tt.i( byval k as long ) as long : return a( k ) : end property
property tt.i( byval k as long, byval v as long ) : a( k ) = v : end property
property tt.so( byval v as long ) : n = v : end property
property tt.br( ) byref as long : return n : end property
dim as tt t
dim as tt ptr tp = @t
( t.p ) = 3
( tp->p ) = 3
( t.s ) = "q"
( t.i( 1 ) ) = 3
( t.so ) = 3
( t.p ) += 3
( ( t.p ) ) = 3
sub tt.m( )
    ( p ) = 3
    ( this.p ) = 3
end sub
( t.br ) = 3
t.p = 3
t.i( 1 ) = 3
