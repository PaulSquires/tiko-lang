'' 't = u', A USTRING INTO A STRUCTURE THAT STARTS WITH A STRING AND HAS NO 'let': the text goes into the string,
'' and no constructor runs. Output of fbc 1.20; 1.10.1 has no ustring.
type Tx
    s as string
    n as long
    declare constructor( )
    declare constructor( byref x as string )
    declare destructor( )
end type
constructor Tx( ) : n = 1 : end constructor
constructor Tx( byref x as string ) : print "never" : s = "[" + x + "]" : end constructor
destructor Tx( ) : print "~"; s : end destructor
type Wx extends Tx
    k as long
end type
type Hx
    q as long
    t as Tx
end type
dim shared g as Tx
type Ax
    s as string
    k as long
    declare operator @( ) as long ptr
end type
operator Ax.@( ) as long ptr : return @k : end operator
function r1( byref x as ustring ) as Tx : r1 = x : end function
function r2( byref x as ustring ) as Tx : function = x : end function
function rb( ) byref as Tx : return g : end function
function fu( ) as ustring : return "fu" : end function
sub part( )
    dim t as Tx, u as ustring = "abc", f5 as ustring * 5 = "fix", a( 1 ) as Tx, h as Hx, wd as Wx
    t = u : print t.s; t.n
    t = f5 : print t.s; len( t.s )
    t = fu( ) : print t.s
    t = u + "x" : print t.s
    a( 1 ) = u : print a( 1 ).s
    h.q = 5 : h.t = u : print h.t.s; h.q
    dim p as Tx ptr = @t
    *p = f5 : print t.s
    u = "changed" : print a( 1 ).s
    wd = u : print wd.s
    t = u + t.s : print t.s
    print r1( u ).s; " "; r2( u ).s
    rb( ) = u : print g.s
    dim o as Ax : o = u : print o.s; o.k
end sub
part( )
print "end"
