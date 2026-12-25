'' 'Thing( c )' of a const c, over a Thing with a destructor and only 'constructor( byref o as Thing )': the copy
'' is made without running the constructor, and each object is destroyed once.
type Thing
    dim as string s
    declare constructor( )
    declare constructor( byref o as Thing )
    declare destructor( )
end type
constructor Thing( ) : s = "x" : print "ctor "; : end constructor
constructor Thing( byref o as Thing ) : s = o.s & "y" : print "copy "; : end constructor
destructor Thing( ) : print "~" & s & " "; : end destructor
type H : h as Thing : end type
sub show( byref x as const Thing ) : print x.s & " "; : end sub
sub s1( ) : dim as const Thing c = Thing( ) : dim as Thing q = Thing( c ) : print q.s & " "; : end sub
sub s2( ) : dim as const Thing c = Thing( ) : dim as Thing ptr q = new Thing( c ) : print q->s & " "; : delete q : end sub
sub s3( ) : dim as const Thing c = Thing( ) : dim as Thing q = type<Thing>( c ) : print q.s & " "; : end sub
sub s4( ) : dim as const Thing c = Thing( ) : show( Thing( c ) ) : end sub
sub s5( ) : dim as const H c = H( ) : dim as Thing q = Thing( c.h ) : print q.s & " "; : end sub
sub s6( ) : dim as Thing n : dim as const Thing ptr c = @n : dim as Thing q( 1 ) = { Thing( *c ), Thing( n ) } : print q( 0 ).s & " " & q( 1 ).s & " "; : end sub
s1( ) : print : s2( ) : print : s3( ) : print : s4( ) : print : s5( ) : print : s6( ) : print
type B : s as string : declare constructor( ) : declare operator let( byref o as B ) : declare destructor( ) : end type
constructor B( ) : s = "b" : end constructor
operator B.let( byref o as B ) : print "let "; : s = o.s : end operator
destructor B( ) : end destructor
type D extends B : z as int32 : end type
dim as const D dc = D( ) : dim as B bb : bb = dc : print bb.s
