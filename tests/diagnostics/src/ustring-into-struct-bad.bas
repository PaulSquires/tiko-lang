'' See ../ustring-into-struct-bad.test.
type N
	n as long
	s as string
	declare constructor( )
	declare constructor( byref x as string )
end type
constructor N( ) : end constructor
constructor N( byref x as string ) : s = x : end constructor
function f( byref x as ustring ) as N
	f = x
end function
dim as N t1
dim as ustring u = "abc"
dim as ustring * 5 f5 = "fix"
t1 = u
t1 = f5
t1 = u + "x"
