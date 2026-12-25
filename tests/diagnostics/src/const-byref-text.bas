'' A const string for a parameter with no written mode is by reference, and refused.
sub g( x as string ) : end sub
sub gb( byref x as int32 ) : end sub
type T_ : declare sub mt( x as string ) : as int32 z : end type
sub T_.mt( x as string ) : end sub
dim as const string s = "a"
dim as const int32 n = 1
dim as T_ t
g( s )
t.mt( s )
gb( n )
