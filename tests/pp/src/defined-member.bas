'' 'defined( m )', m a member, inside its own TYPE and its methods; and a built-in's own name.
type T
    n as long
    declare sub meth( )
    declare static sub smeth( )
    declare property pr( ) as long
    enum : inE : end enum
    const K = 5
    static sv as long
#if defined( meth )
#define IN_meth
#endif
#if defined( n )
#define IN_n
#endif
#if defined( sv )
#define IN_sv
#endif
#if defined( pr )
#define IN_pr
#endif
#if defined( smeth )
#define IN_smeth
#endif
#if defined( inE )
#define IN_inE
#endif
#if defined( K )
#define IN_K
#endif
#if defined( T )
#define IN_T
#endif
#if defined( later )
#define IN_later
#endif
    declare sub later( )
end type
type D extends T
    declare sub dm( )
    declare constructor( )
#ifdef meth
#define DV_meth
#endif
#ifdef dm
#define DV_dm
#endif
#ifdef later
#define DV_later
#endif
#ifdef nosuch
#define DV_nosuch
#endif
end type
dim T.sv as long
sub show( ) : print : end sub
print "body: ";
#ifdef IN_meth
print "meth ";
#endif
#ifdef IN_n
print "n ";
#endif
#ifdef IN_sv
print "sv ";
#endif
#ifdef IN_pr
print "pr ";
#endif
#ifdef IN_smeth
print "smeth ";
#endif
#ifdef IN_inE
print "inE ";
#endif
#ifdef IN_K
print "K ";
#endif
#ifdef IN_T
print "T ";
#endif
#ifdef IN_later
print "later ";
#endif
print
print "derived: ";
#ifdef DV_meth
print "meth ";
#endif
#ifdef DV_dm
print "dm ";
#endif
#ifdef DV_later
print "later ";
#endif
#ifdef DV_nosuch
print "nosuch ";
#endif
print
sub T.meth( )
    print "method: ";
#if defined( meth )
    print "meth ";
#endif
#if defined( n )
    print "n ";
#endif
#if defined( sv )
    print "sv ";
#endif
#if defined( pr )
    print "pr ";
#endif
#if defined( smeth )
    print "smeth ";
#endif
#if defined( later )
    print "later ";
#endif
#if defined( inE )
    print "inE ";
#endif
#if defined( K )
    print "K ";
#endif
#if defined( dm )
    print "dm ";
#endif
    print
end sub
sub T.smeth( ) : end sub
sub T.later( ) : end sub
property T.pr( ) as long : return 1 : end property
constructor D( ) : end constructor
sub D.dm( )
    print "derived method: ";
#if defined( meth )
    print "meth ";
#endif
#if defined( dm )
    print "dm ";
#endif
#if defined( pr )
    print "pr ";
#endif
#if defined( n )
    print "n ";
#endif
    print
end sub
dim o as T, x as D
o.meth( )
x.dm( )
print "module: ";
#if defined( meth )
print "meth ";
#endif
#if defined( n )
print "n ";
#endif
#if defined( sv )
print "sv ";
#endif
#if defined( T )
print "T ";
#endif
#if defined( D )
print "D ";
#endif
#if defined( T.meth )
print "T.meth ";
#endif
#if defined( T.n )
print "T.n ";
#endif
print
print "names: ";
#if defined( rnd )
print "rnd ";
#endif
#if defined( .rnd )
print ".rnd ";
#endif
#if defined( ..rnd )
print "..rnd ";
#endif
#if defined( sin )
print "sin ";
#endif
#if defined( .sin )
print ".sin ";
#endif
#if defined( cls )
print "cls ";
#endif
#if defined( .cls )
print ".cls ";
#endif
#if defined( left )
print "left ";
#endif
#if defined( rgb )
print "rgb ";
#endif
#if defined( allocate )
print "allocate ";
#endif
#if defined( bit )
print "bit ";
#endif
#if defined( nosuch )
print "nosuch ";
#endif
#if defined( .nosuch )
print ".nosuch ";
#endif
print
namespace N
sub s( )
#if defined( .rnd )
    print ".rnd ";
#endif
#if defined( rnd )
    print "rnd ";
#endif
    print
end sub
end namespace
N.s( )
#undef rnd
#ifndef rnd
print "rnd gone"
#endif
