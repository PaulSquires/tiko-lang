'' A CONST GIVEN TO A 'byref as long', on every road to a parameter. fbc's 181 for each.
type T
    v as long
    declare constructor( )
    declare constructor( byref x as long )
    declare operator let( byref x as long )
    declare operator +=( byref x as long )
    declare operator []( byref x as long ) as long
    declare property q( byref x as long )
    declare const sub m( )
end type
type D extends T
    declare constructor( byval n as long )
end type
constructor T( ) : end constructor
constructor T( byref x as long ) : x = 99 : end constructor
operator T.let( byref x as long ) : x = 99 : end operator
operator T.+=( byref x as long ) : x = 99 : end operator
operator T.[]( byref x as long ) as long : x = 99 : return 0 : end operator
property T.q( byref x as long ) : x = 99 : end property
operator -( byref a as T, byref x as long ) as long : x = 99 : return 0 : end operator
sub s( byref x as long ) : x = 99 : end sub
dim shared as const long k = 1
constructor D( byval n as long )
    base( k )                                     '' 25
end constructor
sub T.m( )
    s( v )                                        '' 28
    s( this.v )                                   '' 29
end sub
dim as sub( byref x as long ) p = @s
dim as T t1, t2 = T( )
s( k )                                            '' 33
p( k )                                            '' 34
dim as T t3 = T( k )                              '' 35
dim as T t4 = k                                   '' 36
dim as T ptr tp = new T( k )                      '' 37
t1 = k                                            '' 38
t1 += k                                           '' 39
print t1[ k ]                                     '' 40
t1.q = k                                          '' 41
print t1 - k                                      '' 42
dim as T t5 = type<T>( k )                        '' 43
dim as long n = 2
s( n ) : p( n ) : t1 = n : t1 += n : t1.q = n : dim as T t6 = T( n )
