'' '#print typeof( x )' prints the TYPE, as fbc does -- print-typeof.test. Each line's
'' expected text is fbc 1.10.1's own (2026-12-09), except where the test says otherwise.
type T
  a as integer
end type
type UT as T
namespace NS
  type Q
    b as long
  end type
end namespace
enum E : e1 : end enum
dim i as integer, s as string, z as zstring * 5, w as wstring * 3, f as string * 4
dim cicp as const integer const ptr = 0
dim t as T, u as UT, q as NS.Q, ee as E
dim arr(3) as single, dyn() as double
dim fp as function( byval x as integer ) as long
dim sp as sub( byval k as short, byref r as double )
#print typeof(i)
#print typeof(s)
#print typeof(z)
#print typeof(w)
#print typeof(f)
#print typeof(cicp)
#print typeof(t)
#print typeof(u)
#print typeof(q)
#print typeof(ee)
#print typeof(arr)
#print typeof(dyn)
#print typeof(fp)
#print typeof(sp)
#print typeof(@sp)
#print typeof(i + 1.0)
#print typeof("abc")
#print TYPEOF( integer ptr )
dim h as integer
scope
  dim h as string
  #print typeof(h)
end scope
#print typeof(h)
type W
  x as integer
  declare sub m1()
end type
sub W.m1()
  #print typeof(this)
  #print typeof(@this)
end sub
dim pz as zstring ptr, pw as wstring ptr
dim fr as function( ) byref as long
#print typeof(pz)
#print typeof(pw)
#print typeof(fr)
#print typeof( sub( () as integer, as zstring ) )
#print typeof(zstring)
