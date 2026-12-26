'' A text that is not a ustring does not go into a record with nothing to take it.
type T : s as string : n as long : end type
type N : n as long : s as string : end type
dim shared as zstring * 5 z = "zz"
dim shared as wstring * 5 w = "ww"
dim shared as ustring u
dim t1 as T
t1 = str( 5 )
t1 = wstr( u )
t1 = wstr( "a" )
t1 = z
dim q1 as T = str( 5 )
dim q2 as T = wstr( u )
dim q3 as T = z
dim q4 as T = w
dim q5( 1 ) as T = { z, w }
dim q6 as N = u
sub p( byref x as T = u ) : end sub
function g( ) as T : return z : end function
