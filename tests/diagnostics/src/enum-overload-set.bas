'' IN AN OVERLOAD SET AN ENUM PARAMETER TAKES ONLY ITS ENUM, and an operator is a set by itself.
enum E : e1 : e2 : end enum
enum G : g1 : g2 : end enum
type T
    v as long
    declare constructor( )
    declare constructor( byval x as E )
    declare operator let( byval x as E )
    declare operator +=( byval x as E )
    declare sub m overload( byval x as E )
    declare sub m( byval x as E, byval y as long )
end type
constructor T( ) : end constructor
constructor T( byval x as E ) : end constructor
operator T.let( byval x as E ) : end operator
operator T.+=( byval x as E ) : end operator
sub T.m( byval x as E ) : end sub
sub T.m( byval x as E, byval y as long ) : end sub
sub f overload( byval x as E ) : end sub
sub f( byval x as E, byval y as long ) : end sub
sub n( byval x as E ) : end sub
dim as T t1 : dim as long k = 1 : dim as G gv = g1 : dim as zstring * 4 z = "a"
f( 1 )                                            '' 23
f( k )                                            '' 24
f( "a" )                                          '' 25
f( z )                                            '' 26
f( gv )                                           '' 27
f( e1 or e2 )                                     '' 28
t1.m( 1 )                                         '' 29
dim as T t2 = T( 1 )                              '' 30
t1 = 1                                            '' 31
t1 += 1                                           '' 32
dim as T ptr tp = new T( 1 )                      '' 33
f( e1 ) : f( e2, 1 ) : t1.m( e1 ) : n( 1 ) : n( gv ) : t1 = e1 : t1 += e2
