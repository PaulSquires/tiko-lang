'' 'T( c )', 'new T( c )' and 'type<T>( c )' of a const c over 'constructor( byref as T )': the
'' implicit copy, c unchanged.
#macro mk( T, X )
type T : z as long : s as string : declare constructor( ) : declare constructor( byref o as T ) : X : end type
constructor T( ) : z = 1 : s = "x" : end constructor
constructor T( byref o as T ) : z = o.z + 10 : s = o.s & "y" : o.z = 99 : end constructor
#endmacro
mk( A, )
mk( B, declare constructor( byref o as const B ) )
constructor B( byref o as const B ) : z = o.z + 100 : s = o.s & "k" : end constructor
mk( L, declare operator let( byref o as const L ) )
operator L.let( byref o as const L ) : z = o.z + 1000 : s = o.s & "l" : end operator
type D extends A : w as long : end type
type H : m as A : declare const sub g( ) : end type
sub H.g( ) : dim x as A = A( m ) : print x.z; " "; x.s : end sub
function r( byref o as const A ) as A : return A( o ) : end function
dim shared ca as const A = A( ), cb as const B = B( ), kl as const L = L( ), cd as const D = D( ), h1 as H
dim shared sh as A = A( ca )
scope
    dim x as A = A( ca ), y as A = type<A>( ca ), n as A ptr = new A( ca )
    print x.z; " "; x.s; y.z; n->z; A( ca ).z; sh.z; r( ca ).z; ca.z
    delete n
    static st as A = A( ca ) : print st.z
    dim v as A = A( cd ) : print v.z; cd.z
    h1.g( )
end scope
scope
    dim x as B = B( cb ), y as L = L( kl ), v as B, z as B = B( v )
    print x.z; " "; x.s; y.z; " "; y.s; z.z; v.z
end scope
