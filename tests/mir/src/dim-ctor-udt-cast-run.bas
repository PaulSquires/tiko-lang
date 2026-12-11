'' A constructor taking a UDT the initialiser only CASTS to: E's 'operator cast', then D's
'' constructor, as fbc-modern 1.20 builds it. 'dim as D d = e' compiled cleanly and copied E's
'' own bytes as the Other (2 where fbc prints 15); 'D( e )' was TKO0632; 'for each q as D in es'
'' was TKO1352. By value -- a plain Other passed as a value, one owning a string passed as a
'' copy destroyed after the call -- and by reference; through 'dim', 'D( e )', 'new', a
'' function's 'return e', a field's '= e' and the loop. fbc-modern 1.20 prints these lines.
type Other : as long v : end type
type Owner
    as string s
    declare destructor( )
end type
destructor Owner( )
    s = ""
end destructor
type E
    as long n
    declare operator cast( ) as Other
    declare operator cast( ) as Owner
end type
operator E.cast( ) as Other
    dim as Other o
    o.v = n * 7
    return o
end operator
operator E.cast( ) as Owner
    dim as Owner o
    o.s = "e" & n
    return o
end operator
type D
    as long k
    declare constructor( byval o as Other )
end type
constructor D( byval o as Other )
    k = o.v + 1
end constructor
type DR
    as long k
    declare constructor( byref o as Other )
end type
constructor DR( byref o as Other )
    k = o.v + 2
end constructor
type DS
    as string k
    declare constructor( byval o as Owner )
end type
constructor DS( byval o as Owner )
    k = "<" & o.s & ">"
end constructor
function mk( byref ee as E ) as D
    return ee
end function
dim shared as E gEv
gEv.n = 5
type H
    as D f = gEv
end type

dim as E es(1)
es(0).n = 1 : es(1).n = 2
dim as D d0 = es(1)
print d0.k
dim as D d1 = D( es(0) )
dim as D ptr pd = new D( es(1) )
dim as D d2 = mk( es(1) )
print d1.k; pd->k; d2.k
delete pd
dim as H hh
print hh.f.k
dim as DR r0 = es(1)
dim as DS s0 = es(1)
print r0.k; " "; s0.k
for each q as D in es
    print q.k;
next
for each q as DR in es
    print q.k;
next
for each q as DS in es
    print " "; q.k;
next
print
