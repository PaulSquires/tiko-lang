'' fbc #355: 'redim a( i, j ).v( n )' resizes the dynamic array FIELD of element a( i, j ) -- the
'' same as 'redim (a( i, j ).v)( n )'. fbc 1.10 refuses the unparenthesised form, error 54.
type T
    v( any ) as long
end type
dim a( 1 to 2, 1 to 3 ) as T
dim b( 0 to 2 ) as T
dim s as T
redim a( 2, 3 ).v( 5 )
redim b( 1 ).v( 0 to 3 )
redim s.v( 7 )
redim preserve b( 1 ).v( 0 to 4 )
print ubound( a( 2, 3 ).v ), ubound( b( 1 ).v ), ubound( s.v ), lbound( a( 1, 1 ).v )
print ubound( a( 1, 1 ).v )
