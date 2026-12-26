'' AN INTEGER OR AN ENUM FOR A POINTER is what fbc's overload pick takes last: anything else in the set
'' that fits wins. fbc 1.10.1 and 1.20 print the same. tiko took the pointer over H, built from a long.
type H : n as long : declare constructor( byval n as long ) : end type
constructor H( byval n as long ) : this.n = n : end constructor
enum E : e1 = 3 : end enum
sub s4 overload( byval p as long ptr ) : print "ptr" : end sub
sub s4( byval h_ as H ) : print "H"; h_.n : end sub
sub s5 overload( byval h_ as H ) : print "H"; h_.n : end sub
sub s5( byval p as any ptr ) : print "ptr" : end sub
sub two overload( byval p as any ptr, byval k as long ) : print "ptr,long" : end sub
sub two( byval h_ as H, byval k as double ) : print "H,double" : end sub
sub tw2 overload( byval p as any ptr, byval k as long ) : print "ptr,long" : end sub
sub tw2( byval h_ as H, byval k as long ) : print "H,long" : end sub
sub st overload( byref h_ as H ) : print "H" : end sub
sub st( byval p as any ptr ) : print "ptr" : end sub
sub nn overload( byval a as any ptr, byval b as any ptr, byval c as any ptr, byval d as any ptr, byval e as any ptr ) : print "five" : end sub
sub nn( byval a as string ) : print "one" : end sub
dim l as long = 4 : const KK = 9
s4 5 : s4 0 : s4 l : s4 KK : s4 e1 : s4 0ull : s4 clng( 0 ) : s4 @l : s4 cptr( any ptr, 0 )
s5 5 : s5 0 : s5 @l
two 5, 5l : tw2 5l, 5l : st 0 : nn 0, 0, 0, 0, 0
type C : z as long
  declare constructor( ) : declare constructor( byval p as any ptr ) : declare constructor( byval h_ as H )
  declare sub m( byval p as any ptr ) : declare sub m( byval h_ as H )
  declare operator let( byval p as any ptr ) : declare operator let( byval h_ as H )
end type
constructor C( ) : end constructor
constructor C( byval p as any ptr ) : print "ctor ptr" : end constructor
constructor C( byval h_ as H ) : print "ctor H"; h_.n : end constructor
sub C.m( byval p as any ptr ) : print "m ptr" : end sub
sub C.m( byval h_ as H ) : print "m H"; h_.n : end sub
operator C.let( byval p as any ptr ) : print "let ptr" : end operator
operator C.let( byval h_ as H ) : print "let H"; h_.n : end operator
dim c0 as C, c1 as C = 5, c2 as C = C( 0 ), c3 as C = C( @l )
c0.m 5 : c0.m 0 : c0.m @l
c0 = 5 : c0 = 0 : c0 = @l
