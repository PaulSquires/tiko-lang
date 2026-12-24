'' A NUMBER FOR A BYREF 'let' OR 'op=' PASSES ITS ADDRESS, or a temporary's; 'T( k )' over a const and a
'' non-const 'byref as long' takes the const one for a const; ANDALSO reads a type's cast.
type T
    v as long
    declare operator let( byref n as long )
    declare operator +=( byref n as long )
end type
operator T.let( byref n as long ) : v = n : n += 100 : end operator
operator T.+=( byref n as long ) : v += n : n += 1 : end operator
type P
    v as long
    declare constructor( byref n as long )
    declare constructor( byref n as const long )
end type
constructor P( byref n as long ) : v = 1 : n = 50 : end constructor
constructor P( byref n as const long ) : v = 2 : end constructor
type B
    v as long
    declare operator cast( ) as boolean
end type
operator B.cast( ) as boolean : print "cast"; v : return v <> 0 : end operator
enum E : e1 : e2 : end enum
type L
    a as long
    declare operator cast( ) as E
    declare operator cast( ) as long
end type
operator L.cast( ) as E : return e2 : end operator
operator L.cast( ) as long : return 7 : end operator
sub f overload( byval x as E ) : print "E"; x : end sub
sub f( byval x as long ) : print "long"; x : end sub
sub g( byval x as E ) : print "gE"; x : end sub

dim as T t1
dim as long k = 3
t1 = k : print t1.v; k
t1 = 4 : print t1.v
t1 += k : print t1.v; k
t1 += 5 : print t1.v

dim as const long kc = 8
dim as P p1 = P( kc ), p2 = P( k ) : print p1.v; p2.v; k; kc

dim as B b0, b1 : b1.v = 1
if b0 andalso b1 then print "yes" else print "no"
if b1 orelse b0 then print "yes" else print "no"
if b1 andalso (k = 50) then print "yes" else print "no"
print cbool( b1 ); b1 andalso b1

dim as L l1
print l1 + 1; 1 - l1; l1 * 1.5; l1 + e2
dim as double d = l1 : print d
k = 1 : k += l1 : print k

f( 2.5 ) : f( e2 ) : g( 1 ) : g( e2 )

dim as zstring * 8 z = "abc"
select case z[ 0 ] : case "a" : print "a" : case "abc" : print "abc" : case else : print "else" : end select
select case as const z[ 0 ] : case 97 : print "97" : case else : print "else" : end select
select case z[ 0 ] + 0 : case 97 : print "97" : case else : print "else" : end select
type Z8 : z as zstring * 8 : end type
dim as Z8 zz : zz.z = "abc"
select case zz.z[ 0 ] : case 97 : print "97" : case else : print "else" : end select
