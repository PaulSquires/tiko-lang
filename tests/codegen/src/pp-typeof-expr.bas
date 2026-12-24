'' '#if typeof( x )' over a field, an element, a call or any other expression, and 'defined( NS.x )':
'' TKO0308 until 2026-12-24. Each line is what fbc 1.10.1 and 1.20 print.
enum EN : e1 : e2 : end enum
type I1 : c as long : z as zstring * 5 : s as string : end type
type R
    c as long
    n as I1
    a( 0 to 3 ) as integer
    ia( 0 to 3 ) as I1
    p as long ptr
    ip as I1 ptr
    e as EN
    f as string * 6
    cc as const long
    zp as zstring ptr
    fp as function( byval as long ) as double
    static sf as ushort
    declare function m( ) as double
    declare sub t( )
end type
dim shared R.sf as ushort
function R.m( ) as double : return 0 : end function
namespace NS : dim shared nv as R : const k = 5 : sub p( ) : end sub : end namespace
dim shared r1 as R
dim shared rp as R ptr : rp = @r1
dim ra( 0 to 2 ) as R

#macro same( n, a, b )
#if typeof( a ) = typeof( b )
print n; " yes"
#else
print n; " no"
#endif
#endmacro

sub R.t( )
    same( "this", this.c, long )
    same( "implicit", n, I1 )
end sub

sub params( byref a as R, byval b as R ptr, c( ) as R )
    same( "param", a.c, long )
    same( "param ptr", b->n.z, zstring * 5 )
    same( "param array", c( 0 ).e, EN )
end sub

same( "field", r1.c, long )
same( "field double", r1.c, double )
same( "nested", r1.n.s, string )
same( "array", r1.a, integer )
same( "element", r1.ia( 1 ).c, long )
same( "pointer", rp->c, long )
same( "deref", (*rp).n, I1 )
same( "index", rp[0].ip, I1 ptr )
same( "through", rp->ip->c, long )
same( "ra", ra( 1 ).p, long ptr )
same( "enum", r1.e, EN )
same( "fixed", r1.f, string * 6 )
same( "fixed string", r1.f, string )
same( "const", r1.cc, const long )
same( "const long", r1.cc, long )
same( "zstring ptr", r1.zp, zstring ptr )
same( "method", r1.m( ), double )
same( "call", r1.fp( 1 ), double )
same( "static", R.sf, ushort )
same( "type field", R.c, long )
same( "namespace", NS.nv.c, long )
same( "sum", r1.c + 1, integer )
same( "address", @r1.c, long ptr )
same( "typeof", typeof( r1.c ) ptr, long ptr )
same( "literal", "abc", zstring * 4 )
same( "two fields", r1.c, r1.n.c )
#if typeof( r1.c ) = "LONG"
print "text yes"
#endif
#if typeof( r1.fp ) = "FUNCTION(AS LONG) AS DOUBLE"
print "proc yes"
#endif
#if 0
#elseif typeof( r1.c ) = typeof( long )
print "elseif yes"
#endif
with r1
same( "with", .c, long )
with .n
same( "with nested", .z, zstring * 5 )
end with
end with

'' ...and a plain name keeps what its declaration says.
dim cl as const long = 5
const kl as long = 5
dim zz as zstring * 9
same( "dim const", cl, long )
same( "dim const const", cl, const long )
same( "const", kl, long )
same( "zstring * 9", zz, zstring )
same( "zstring * 9 same", zz, zstring * 9 )
type ZP as zstring ptr
same( "alias", ZP, zstring ptr )
sub v7a( ) : dim v7 as long : end sub
sub v7b( )
    var v7 = 5.5
    same( "var", v7, double )
end sub

type T5
    c as long
#if typeof( r1.c ) = typeof( long )
    d as long
#endif
end type
print sizeof( T5 )

#if defined( NS.nv )
print "NS.nv defined"
#endif
#if defined( NS.p ) and defined( NS.k )
print "NS.p, NS.k defined"
#endif
#if defined( NS.nope )
print "NS.nope defined"
#endif
#if defined( R.c ) andalso defined( R.m ) andalso defined( R.sf )
print "R.c, R.m, R.sf defined"
#endif
#if defined( R.nope )
print "R.nope defined"
#endif
#if defined( EN.e1 )
print "EN.e1 defined"
#endif
type BA extends object : bx as long : end type
type DA extends BA : dx as long : end type
#if defined( DA.bx )
print "DA.bx defined"
#endif
#ifdef NS.nv
print "ifdef NS.nv"
#endif
#ifndef NS.nope
print "ifndef NS.nope"
#endif
#ifdef R.nope
print "ifdef R.nope"
#endif
#ifdef ..r1
print "ifdef ..r1"
#endif
type PT : x as long : declare constructor( ) : declare sub s( byref k as long ) : declare sub s( ) : end type
constructor PT( ) : end constructor
type CT as sub cdecl( byref as PT )
type ST as sub( byref as PT, byref as long )
same( "procptr", CT, procptr( PT.constructor ) )
same( "procptr byref", ST, procptr( PT.s ) )
same( "procptr signature", ST, procptr( PT.s, sub( ) ) )
#if defined( PT.constructor )
print "PT.constructor defined"
#endif
r1.t( )
params( r1, rp, ra( ) )
v7b( )
