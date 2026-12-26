'' A USER OPERATOR'S STRING IN A STRING BUILT-IN: 'len( -w )', 'ucase( w + w )', 'write -w'. fbc 1.10.1
'' and 1.20 print the same; TKO0994 here.
type T : n as long : end type
operator -( byref a as T ) as string : return "abcd" : end operator
operator not( byref a as T ) as string : return "abc" : end operator
operator +( byref a as T, byref b as T ) as string : return "abcdef" : end operator
operator *( byref a as T, byref b as T ) as long : return 7 : end operator
sub f( byref s as string ) : print s; len( s ) : end sub
dim w as T
print len( -w ); len( not w ); len( w + w ); len( (-w) ); len( w * w ); len( (w + w) & (-w) )
print asc( -w ); instr( -w, "c" ); " "; ucase( -w ); " "; left( -w, 2 ); " "; mid( w + w, 2, 2 ); " "; trim( -w ); " "; right( not w, 1 )
write -w, w + w
f -w
dim n as long = len( -w ) : print n
dim s as string = ucase( w + w ) : print s : s = left( -w, 1 ) & right( -w, 1 ) : print s
for i as long = 1 to 3 : print len( -w ); : next : print
