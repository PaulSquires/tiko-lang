type T
    a as long
    s as string
    declare sub m( )
    declare sub n( byval k as long )
    declare function g( ) as T
    declare property v( ) as long
end type
sub T.m( ) : print "m"; a : end sub
sub T.n( byval k as long ) : print "n"; a; k : end sub
function T.g( ) as T : dim r as T : r.a = a + 1 : return r : end function
property T.v( ) as long : return a * 2 : end property
dim shared kept as T
kept.a = 40
function f( ) as T : print "f "; : dim r as T : r.a = 9 : r.s = "text" : return r : end function
function fb( ) byref as T : return kept : end function
function fp( ) as T ptr : return @kept : end function
namespace N
    function h( ) as T : dim r as T : r.a = 7 : return r : end function
end namespace
f.m( )
f.m
f.n 3
f.n( 4 )
f.g.m( )
f.g( ).m( )
f( ).m( )
(f).m( )
fb.m( )
fp->m( )
.f.m( )
N.h.m( )
N.h.n 3
print f.v
print (f).a
print (f).s
