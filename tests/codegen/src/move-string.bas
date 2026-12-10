'' move( s ) over a var-length string (RFC 0018, the string amendment): the buffer is handed
'' over at every sink and the source left "". 'same' compares the data pointer before and after.
#import "std/containers"

dim shared as any ptr g

function Same( byval p as any ptr ) as string
    return iif( p = g, "same", "COPIED" )
end function

sub Take( byval p as string )
    print "byval:  "; Same( strptr( p ) ); " "; p
end sub

function Give( byval p as string ) as string
    return move( p )
end function

sub MoveRef( byref p as string, byref into as string )
    into = move( p )
end sub

function MakeS( ) as string
    return "made"
end function

type Holder
    as string name
end type

dim as string s = "one", t, u
g = strptr( s )
dim as string d = move( s )
print "dim:    "; Same( strptr( d ) ); " ["; s; "]"
t = move( d )
print "assign: "; Same( strptr( t ) ); " ["; d; "]"
Take( move( t ) )
print "after:  ["; t; "]"
s = "two" : g = strptr( s )
u = Give( move( s ) )
print "return: "; Same( strptr( u ) ); " ["; s; "]"
MoveRef( u, t )
print "byref:  "; Same( strptr( t ) ); " ["; u; "]"

'' Containers: Push, Insert, a field, an element
dim as containers.Array( of string ) a
s = "three" : g = strptr( s )
a.Push( move( s ) )
print "Push:   "; Same( strptr( a[ 0 ] ) ); " ["; s; "] "; a[ 0 ]
s = "four" : g = strptr( s )
a.Insert( 0, move( s ) )
print "Insert: "; Same( strptr( a[ 0 ] ) ); " ["; s; "] "; a[ 0 ]
dim as Holder h
h.name = "five" : g = strptr( h.name )
s = move( h.name )
print "field:  "; Same( strptr( s ) ); " ["; h.name; "]"
dim as string arr( 1 ) = { "six", "seven" }
g = strptr( arr( 1 ) )
s = move( arr( 1 ) )
print "elem:   "; Same( strptr( s ) ); " ["; arr( 1 ); "]"

'' Reading it: the temporary is released by what reads it
s = "eight"
print "len:    "; len( move( s ) ); " ["; s; "]"
s = "nine"
print "concat: "; move( s ) & "!"; " ["; s; "]"
s = "self" : s = move( s )
print "self:   "; s

'' A value is moved already (TKO1276): it arrives as it would without move( )
t = move( MakeS( ) ) : print "temp:   "; t
t = move( t & "+" ) : print "chain:  "; t

'' ustring
dim as ustring w = "wide", w2
g = strptr( w )
w2 = move( w )
print "ustr:   "; Same( strptr( w2 ) ); " ["; w; "] "; w2
dim as containers.Array( of ustring ) ua
ua.Push( move( w2 ) )
print "uPush:  "; Same( strptr( ua[ 0 ] ) ); " ["; w2; "] "; ua[ 0 ]

'' The source is an ordinary empty string afterwards
s = "reused" : print "reuse:  "; s
