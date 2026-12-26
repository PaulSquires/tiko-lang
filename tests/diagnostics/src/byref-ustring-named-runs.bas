type U8 as ustring * 8
type T : u as U8 : end type
sub Show( byref a as U8 ) : print a; len( a ) : end sub
sub Store( byref a as U8 ) : a = "put" : end sub
sub Both( byref a as const U8 ) : print a : end sub
dim as sub( byref as U8 ) p = @Show
dim as U8 u, q( 2 )
u = "u" : q( 1 ) = "el"
dim as T o
o.u = "fld"
Show( u ) : Show( q( 1 ) ) : Show( o.u ) : Both( u )
Store( u ) : p( u )
dim byref r as U8 = u
r = "ref" : print u
