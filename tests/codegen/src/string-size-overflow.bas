'' MID with a huge length, and NEW T[n] with counts whose byte size does not fit.
dim as integer huge = &h7FFFFFFFFFFFFFFF
dim as string s = "hello" : dim as wstring * 8 w = "hello" : dim as ustring u = "hello"
dim as zstring * 8 z = "hello"
print mid( s, 2, huge ); " "; mid( z, 2, huge ); " "; str( mid( w, 2, huge ) ); " "; mid( u, 2, huge )
print mid( s, 2, 3 ); " "; str( mid( w, 2, 3 ) ); " "; mid( u, 2, 3 ); " "; str( mid( w, 5, 9 ) ); " ["; str( mid( w, 6, 1 ) ); "]"

type Pair
    as longint a, b
end type
type Counted
    as longint n
    declare constructor( )
    declare destructor( )
end type
dim shared as integer made, gone
constructor Counted( ) : made += 1 : end constructor
destructor Counted( ) : gone += 1 : end destructor

dim as integer n = (cast( integer, 1 ) shl 60) + 1
dim as Pair ptr p = new Pair[n]
print "16 bytes: "; p = 0
p = new Pair[n] { any }
print "any: "; p = 0
n = (cast( integer, 1 ) shl 61) - 1             '' * 8 + the 8-byte count is 2^64
dim as Counted ptr c = new Counted[n]
print "with a destructor: "; c = 0; made
n = -1
c = new Counted[n]
print "negative: "; c = 0; made
n = 3
c = new Counted[n]
print "three: "; c <> 0; made
delete[] c
print "gone"; gone
n = 0
c = new Counted[n]
print "none:"; made
delete[] c
