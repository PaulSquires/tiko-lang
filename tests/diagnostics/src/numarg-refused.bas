type Txt
    s as string
    declare operator cast( ) as string
end type
operator Txt.cast( ) as string : return s : end operator
dim t as Txt, u as long, p as long ptr, s as string
u = bit( t, 1 )
u = bit( 8, t )
u = bitset( 0, "a" )
u = rgb( t, 0, 0 )
u = rgba( 0, 0, 0, p )
s = hex( 3, t )
s = mid( "abc", t )
s = string( t, 65 )
u = asc( "abc", t )
u = cvi( p )
u = cvl( u )
s = trim( "abc", 5 )
error t
