'' fbc #514: a BYREF ZSTRING / WSTRING bound to a "* N" is cut to N on assignment (fbc 1.10
'' wrote past it into the next field), and "var byref f = <string * N>" is that string, N and all.
type T
    zs as zstring * 4
    ws as wstring * 4
    fs as string * 4
    tail as long
end type
dim t as T
t.tail = 77
dim byref z as zstring = t.zs
z = "abcdefghijkl"
print t.zs, len( z ), t.tail
dim byref w as wstring = t.ws
w = wstr( "ABCDEFGHIJKL" )
print len( w ), t.tail
var byref f = t.fs
f = "0123456789"
print t.fs, len( f ), t.tail
