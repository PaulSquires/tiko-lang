'' 'dim q as T = u' is 'dim q as T' and then 'q = u'. fbc leaves the fields after the text unset, so
'' only the text is printed for a local.
type T : s as string : n as long : end type
type D extends T : m as long : end type
type C : s as string : n as long : declare constructor( ) : declare destructor( ) : end type
constructor C( ) : n = 8 : end constructor
destructor C( ) : print "d" & s : end destructor
type L : n as long : declare operator let( byref x as string ) : end type
operator L.let( byref x as string ) : n = len( x ) : end operator
type K : s as string : declare constructor( byref x as const ustring ) : end type
constructor K( byref x as const ustring ) : s = "k" & x : end constructor
dim shared as ustring u
u = "ab"
dim shared as T late = u                    '' before u has its text
print "["; late.s; "]"
dim t1 as T
t1 = str( u ) : print t1.s
t1 = str( u ) & "x" : print t1.s
t1 = str( u & "z" ) : print t1.s
t1 = str( str( u ) ) : print t1.s
dim q1 as T = u, q2 as T = u & "x", q3 as T = str( u ), q4 as T = "y" & str( u )
print q1.s; " "; q2.s; " "; q3.s; " "; q4.s
dim as ustring ptr pu = @u
dim as ustring * 5 fu = "fx"
dim q5 as T = *pu, q6 as T = fu, q7 as D = u
print q5.s; " "; q6.s; " "; q7.s
dim a( 1 ) as T = { u, u & 2 }
print a( 0 ).s; " "; a( 1 ).s
dim as L l1 = u & "zz" : print l1.n
dim as K k1 = u : print k1.s
function f1( ) as T : return u : end function
function f2( ) as T : return str( u ) : end function
function f3( ) as T : function = u & "z" : end function
function f4( ) as L : return u : end function
print f1( ).s; " "; f2( ).s; " "; f3( ).s; f4( ).n
sub p( byval x as long )
    static s1 as T
    dim c1 as C = u & x
    print c1.s
end sub
p 1 : p 2
type W : t as T : end type
dim w1 as W : w1.t = str( u ) & 5 : print w1.t.s
