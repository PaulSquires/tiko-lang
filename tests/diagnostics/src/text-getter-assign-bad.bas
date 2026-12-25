'' See ../text-getter-assign-bad.test.
type T
	s as string
	z as zstring * 8
	w as wstring * 8
	n as long
	declare property ps( ) byref as string
	declare property pz( ) byref as zstring
	declare property pw( ) byref as wstring
	declare property pc( ) byref as const string
end type
property T.ps( ) byref as string : return s : end property
property T.pz( ) byref as zstring : return z : end property
property T.pw( ) byref as wstring : return w : end property
property T.pc( ) byref as const string : return s : end property
dim as T v
v.ps = "x"
v.pz = "x"
v.pw = "x"
( v.pc ) = "x"
( v.ps ) = "x"
