'' A RECORD WITH A NUMERIC CAST, in every argument that takes a number.
type Num
    x as long
    declare operator cast( ) as long
end type
operator Num.cast( ) as long : return x : end operator
dim u as Num : u.x = 3
print bit( 8, u ); bitset( 0, u ); bitreset( 15, u )
print "["; hex( 5, 0 + u ); mklongint( u ) = mklongint( 3 ); "]"
print asc( "abc", u ); mid( "abcdef", 2, u ); string( u, 65 ); string( 2, u + 62 )
print instr( u, "abcabc", "a" ); instrrev( "abcabc", "a", u )
print mkshort( u ) = mkshort( 3 ); mki( u ) = mki( 3 ); mkl( u ) = mkl( 3 ); mks( u ) = mks( 3 ); mkd( u ) = mkd( 3 )
dim s as string = "abcdef"
mid( s, u, 2 ) = "XY" : print s
print chr( u + 62 ); space( u ); "|"
print atan2( u, u ) = atan2( 3, 3 ); cvi( mki( 9 ) )
dim p as ubyte ptr = callocate( 4 )
poke p, u : print *p; peek( p )
deallocate p
