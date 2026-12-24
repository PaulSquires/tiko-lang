'' INPUT( n, #f ) and WINPUT( n, #f ) with a count the file itself supplied.
'' See tests/driver/input-count-negative.test.
#lang "fb"

const PATH = "tests/driver/input-count-negative.dat"

dim as integer f = freefile
open PATH for output as #f
print #f, mkl( -1 ); string( 200000, "A" );
close #f

f = freefile
open PATH for binary access read as #f

dim as long n = cvl( input( 4, #f ) )
dim as string s = input( n, #f )
print "narrow"; n; len( s )

dim as wstring * 16 w = winput( n, #f )
print "wide"; len( w )

'' Nothing was consumed, and an ordinary read still works.
s = input( 3, #f )
print "next "; s; seek( f )
s = input( 0, #f )
print "zero"; len( s )
close #f

'' A count whose size in bytes wraps: to zero with a 2-byte wchar, and with a 4-byte one.
dim as integer big = &h7FFFFFFFFFFFFFFF
dim as integer big4 = &h3FFFFFFFFFFFFFFF
w = wspace( big ) : print "wspace"; len( w );
w = wspace( big4 ) : print len( w )
w = wstring( big, 65 ) : print "wstring"; len( w );
w = wstring( big4, 65 ) : print len( w )

'' The heap is intact.
dim as string t
for i as integer = 1 to 2000
	t &= "xy"
next
print "after"; len( t )
kill PATH
