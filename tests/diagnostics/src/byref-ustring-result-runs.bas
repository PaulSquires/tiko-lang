'' 'byref as U8', U8 a name for a 'ustring * 8', as a result. See the .test.
type U8 as ustring * 8
type T
    as U8 u, v( 2 )
    declare function f( ) byref as U8
    declare property p( ) byref as U8
    declare operator []( byval i as long ) byref as U8
end type
dim shared as U8 g, h
dim shared as long n
function f( ) byref as U8 : n += 1 : return g : end function
function either( byref a as U8, byval k as long ) byref as U8
    if k then return a else return g
end function
function again( ) byref as U8 : function = f( ) : end function
function T.f( ) byref as U8 : return u : end function
property T.p( ) byref as U8 : return u : end property
operator T.[]( byval i as long ) byref as U8 : return v( i ) : end operator
sub ps( byref s as string ) : print s; " "; : end sub
sub pu( byref s as ustring ) : print s; " "; : end sub
sub pv( byval s as ustring ) : print s; " "; : end sub
sub pr( byref s as U8 ) : print s : s = "r" : end sub
g = "g" : h = "h"
print f( ); f; len( f( ) ); left( f( ), 1 ); ucase( f ); asc( f( ) ); f( )[ 0 ]
f( ) = "q" : print g
n = 0
f( ) &= "1" : f( ) += "2" : f( ) &= "a" & "b" : print g; n
f( ) = "1234567" : print g; len( g )
dim as ustring tt = f( ) : tt = f & "x" : print tt
dim as string s = f( ) : dim as wstring * 9 w = f( ) : dim as zstring * 9 z = f : dim as U8 k = f( )
print s; len( w ); z; k
g = "gg"
ps( f( ) ) : pu( f( ) ) : pv( f ) : pr( f( ) ) : print g
if f( ) = "r" then print "equal"; f <> "a"; f( ) < h
swap f( ), h : print g; h
f( )[ 0 ] = 65 : mid( f( ), 2, 1 ) = "?" : print g
write f( ) : print using "&"; f( )
dim byref r as U8 = f( ) : r = "z" : print g; ( @( f( ) ) = @g )
var v = f( ) : v = "own" : print g; v
either( k, 1 ) = "k" : either( k, 0 ) = "e" : print k; g; again( )
dim as function( ) byref as U8 fp = @f
fp( ) = "fp" : fp( ) &= "+" : print fp( ); g
dim as T o
o.f( ) = "m" : o.f( ) &= "n" : print o.f; o.p
o.p[ 0 ] = 83 : print o.u; len( o.p )
o[ 1 ] = "one" : o[ 1 ] &= "!" : print o[ 1 ]; o.v( 1 ); len( o[ 1 ] )
