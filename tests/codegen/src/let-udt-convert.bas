'' 't = v', 't += v', 't[ v ]' and 't.pr = v' where the operator takes a structure: v converts by the
'' structure's own constructor, or by v's cast to it.
type Unit
    dim as int32 a
    dim as string s
    declare constructor( )
    declare constructor( byval x as int32 )
    declare constructor( byref t as string )
    declare destructor( )
end type
constructor Unit( ) : end constructor
constructor Unit( byval x as int32 ) : a = x : s = "n" : end constructor
constructor Unit( byref t as string ) : a = len( t ) : s = t : end constructor
destructor Unit( ) : a = 0 : end destructor

type Caster
    dim as int32 q
    declare operator cast( ) as Unit
end type
operator Caster.cast( ) as Unit : dim as Unit u : u.a = q : u.s = "cast" : return u : end operator

type ByV
    dim as int32 got
    dim as string s
    declare operator let( byval x as Unit )
    declare operator +=( byval x as Unit )
    declare operator []( byval x as Unit ) as int32
    declare property pr( byval x as Unit )
end type
operator ByV.let( byval x as Unit ) : got = x.a : s = x.s : end operator
operator ByV.+=( byval x as Unit ) : got += x.a : s &= x.s : end operator
operator ByV.[]( byval x as Unit ) as int32 : return x.a * 10 : end operator
property ByV.pr( byval x as Unit ) : got = x.a + 100 : s = x.s : end property

type ByR
    dim as int32 got
    dim as string s
    declare operator let( byref x as Unit )
    declare operator +=( byref x as Unit )
    declare operator []( byref x as Unit ) as int32
    declare property pr( byref x as Unit )
end type
operator ByR.let( byref x as Unit ) : got = x.a : s = x.s : end operator
operator ByR.+=( byref x as Unit ) : got += x.a : s &= x.s : end operator
operator ByR.[]( byref x as Unit ) as int32 : return x.a * 10 : end operator
property ByR.pr( byref x as Unit ) : got = x.a + 100 : s = x.s : end property

enum Color : red = 3 : end enum

dim shared as ByR glob
dim as ByV v
dim as ByR r
dim as int32 n = 5
dim as string s = "abc"
dim as zstring * 8 z = "zz"
dim as string * 4 f = "ab"
dim as Color e = red
dim as Caster c : c.q = 42

v = n : print v.got; v.s
v = s : print v.got; v.s
v = z : print v.got; v.s
v = f : print v.got
v = e : print v.got; v.s
v = c : print v.got; v.s
r = 7 : print r.got; r.s
r = "lit" : print r.got; r.s
r = c : print r.got; r.s
glob = s : print glob.got; glob.s
v += z : print v.got; v.s
r += c : print r.got; r.s
print v[ n ]; : print v[ s ]; : print v[ c ]
print r[ n ]; : print r[ z ]; : print r[ c ]
v.pr = c : print v.got; v.s
r.pr = f : print r.got
sub inner( )
    static as ByR st
    st = 9 : print st.got; st.s
end sub
inner( )
