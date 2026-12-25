type L : a as long : declare destructor( ) : end type : destructor L( ) : end destructor
type P : a as long : end type
type P2 extends P : b as long : end type
type P3 extends P2 : s as string : end type
type S : t as string : end type
type S2 extends S : b as long : end type
type A : q( 2 ) as string : end type
type A2 extends A : c as long : end type
type Y : q( any ) as long : end type
type Y2 extends Y : c as long : end type
type F : q as string * 4 : end type
type F2 extends F : c as long : end type
type H : m as S : end type
type H2 extends H : c as long : end type
#if defined( L.destructor )
print "L";
#endif
#if defined( P2.destructor ) or defined( S.destructor ) or defined( H.destructor ) or defined( F2.destructor )
print " none";
#endif
#if defined( P3.destructor ) and defined( S2.destructor ) and defined( A2.destructor )
print " P3 S2 A2";
#endif
#if defined( Y2.destructor ) and defined( H2.destructor )
print " Y2 H2"
#endif
#define mac 1
dim ml as long
dim shared sh as long
sub q( byval p as long )
    dim lc as long
    static st as long
#if defined( .lc ) or defined( .p ) or defined( .st ) or defined( ..lc )
    print "local";
#endif
#if defined( .q ) and defined( .sh ) and defined( lc ) and defined( p )
    print "q sh"
#endif
end sub
#if defined( .ml ) or defined( ..ml ) or defined( ..mac ) or defined( .mac )
print "main";
#endif
#if defined( .sh ) and defined( ml ) and defined( mac )
print "sh ml mac"
#endif
#ifdef .len
print "len"
#endif
q( 1 )
