'' A byval string or ustring parameter is the CALLER'S COPY, as fbc-modern 1.20 builds it
'' ('fb_StrAssign( &TMP, -1, &GS, -1, 0 ); ctor( &D, &TMP ); fb_StrDelete( &TMP )'), so a callee
'' assigning to it leaves the caller's string alone. 'dim as Named d = gs', 'new Named( gs )',
'' a field's '= gs', 'n = gs' over 'operator let', 'o.P = gs' over a property setter, and
'' 'ustring' alike handed the callee 'gs' itself and printed 'clobbered'; 'takeN( gs )' over a
'' byval Named stopped with TKO0994. fbc-modern 1.20 prints these lines.
type Named
    as string nm
    declare constructor( byval s as string )
end type
constructor Named( byval s as string )
    nm = "[" & s & "]"
    s = "clobbered"
end constructor
type NamedU
    as ustring nm
    declare constructor( byval s as ustring )
end type
constructor NamedU( byval s as ustring )
    nm = "[" & s & "]"
    s = "clobbered"
end constructor
type N2
    as string nm
    declare constructor( )
    declare operator let( byval s as string )
    declare property P( byval s as string )
    declare sub M( byval s as string )
end type
constructor N2( )
end constructor
operator N2.let( byval s as string )
    nm = "<" & s & ">"
    s = "clobbered"
end operator
property N2.P( byval s as string )
    nm = "{" & s & "}"
    s = "clobbered"
end property
sub N2.M( byval s as string )
    nm = "(" & s & ")"
    s = "clobbered"
end sub
sub takeN( byval n as Named )
    print n.nm;
end sub
function lenOf( byval s as string ) as integer
    s = "clobbered"
    return len( s )
end function

dim shared as string gf1, gf2
dim shared as ustring guf
gf1 = "f1" : gf2 = "f2" : guf = "uf"
type Holder
    as Named h = gf1
    as Named i = Named( gf2 )
    as NamedU j = guf
end type

dim as string g1 = "k1", g2 = "k2", g3 = "k3", g4 = "k4", g5 = "k5", g6 = "k6"
dim as Named d1 = g1
print d1.nm; " "; g1
dim as Named d2 = Named( g2 )
print d2.nm; " "; g2
dim as Named ptr pn = new Named( g3 )
print pn->nm; " "; g3
delete pn
takeN( g4 ) : print " "; g4
dim as integer r = lenOf( g5 )
print r; " "; g5
dim as zstring * 8 gz = "zz"
dim as Named d3 = gz
dim as Named d4 = g6 & "x"
print d3.nm; d4.nm; " "; gz; " "; g6
dim as ustring u1 = "u1", u2 = "u2"
dim as NamedU e1 = u1
dim as NamedU e2 = NamedU( u2 )
print e1.nm; e2.nm; " "; u1; " "; u2
dim as Holder hh
print hh.h.nm; hh.i.nm; hh.j.nm; " "; gf1; " "; gf2; " "; guf
dim as string s1 = "s1", s2 = "s2", s3 = "s3"
dim as N2 n
n = s1 : print n.nm; " "; s1
n.P = s2 : print n.nm; " "; s2
n.M( s3 ) : print n.nm; " "; s3
