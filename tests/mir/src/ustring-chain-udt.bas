'' A TEXT WITH A USTRING IN IT, STORED IN A RECORD THAT STARTS WITH A 'string' and has no 'let': fbc 1.20
'' writes the text there, as for a ustring alone (1.10.1 has no ustring). TKO0738 here.
type T : s as string : n as long : end type
type D extends T : m as long : end type
type L : s as string : declare operator let( byref x as string ) : end type
operator L.let( byref x as string ) : s = "let" & x : end operator
dim t_ as T, u as ustring = "u", s as string = "s", d_ as D, x as L, k as ustring * 5 = "kk", a( 1 ) as T
t_.n = 4
t_ = u & 5 & t_.s : print t_.s : t_ = u & 5 & t_.s : print t_.s
t_ = u & "a" : print t_.s : t_ = u + s : print t_.s : t_ = s & u : print t_.s : t_ = (u & "p") : print t_.s
t_ = u & 5 & 6 & u : print t_.s : t_ = s & u & s : print t_.s : t_ = ucase( u ) : print t_.s : t_ = k & "e" : print t_.s
function fu( ) as ustring : return "fu" : end function
t_ = fu( ) & 1 : print t_.s : t_ = left( u & "abc", 3 ) : print t_.s
a( 1 ) = u & "arr" : print a( 1 ).s : d_ = u & "d" : print d_.s
dim p as T ptr = @t_ : *p = u & "ptr" : print t_.s; t_.n
function ft( byref v as ustring ) as T : function = v & "r" : end function
print ft( u ).s
x = u & "q" : print x.s
'' ...and one that starts with a number.
dim i as integer = 7
t_ = 5 & u : print t_.s : t_ = i & u & t_.s : print t_.s : t_ = 5 & (s & u) : print t_.s : t_ = i & " " & u : print t_.s : t_ = str( 5 ) & u : print t_.s
