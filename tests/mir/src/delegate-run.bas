'' Delegates (claude-docs docs/tiko-comparison/CLOSURES-0.2.0.md): every conversion into one, calls,
'' copies, assignment, move, the empty tests, bound methods, inference, and the refcount balance.
type Counted
    as long v
    declare constructor( )
    declare constructor( byref o as Counted )
    declare destructor( )
end type
dim shared as long live
constructor Counted( ) : live += 1 : end constructor
constructor Counted( byref o as Counted ) : v = o.v : live += 1 : end constructor
destructor Counted( ) : live -= 1 : end destructor

type IntFn as delegate function( byval x as long ) as long
type Pt
    as double x, y
end type
type PtFn as delegate function( byval s as double ) as Pt
type StrFn as delegate function( byref s as string ) as string
type Act as delegate sub( )

function Sq( byval x as long ) as long
    return x * x
end function
function MakeAdder( byval n as long ) as IntFn
    dim as Counted k
    k.v = n
    return function[ byval k ]( byval x as long ) as long : return x + k.v : end function
end function
function Twice( byval f as IntFn, byval x as long ) as long
    return f( f( x ) )
end function
function Apply( of T, U )( byval x as T, byval f as delegate function( byval v as T ) as U ) as U
    return f( x )
end function

type Animal extends object
    as string nm
    declare virtual sub Speak( )
end type
sub Animal.Speak( ) : print "animal "; nm : end sub
type Dog extends Animal
    declare sub Speak( ) override
end type
sub Dog.Speak( ) : print "dog "; nm : end sub
type Counter
    as long n
    declare function Bump( byval by_ as long ) as long
end type
function Counter.Bump( byval by_ as long ) as long : n += by_ : return n : end function

sub Calls( )
    dim as IntFn f = @Sq
    print f( 3 )
    dim as long base_ = 10
    dim as IntFn g = function[ byval base_ ]( byval x as long ) as long : return x + base_ : end function
    print g( 3 )
    dim as IntFn h = MakeAdder( 100 )
    print h( 1 ), live
    print Twice( h, 5 ), Twice( @Sq, 3 )
    print MakeAdder( 7 )( 1 ), live
    dim as IntFn arr( 2 )
    arr( 0 ) = @Sq : arr( 1 ) = g : arr( 2 ) = h
    for i as long = 0 to 2
        print arr( i )( 4 );
    next
    print
    dim as double sc = 2
    dim as PtFn pf = function[ byval sc ]( byval s as double ) as Pt
        dim as Pt p = ( s * sc, s + sc )
        return p
    end function
    dim as Pt q = pf( 3 )
    print q.x, q.y
    dim as string sfx = "!"
    dim as StrFn sf = function[ byval sfx ]( byref s as string ) as string : return s & sfx : end function
    print sf( "hi" )
    dim as Act a = sub[ byval sfx ]( ) : print "act" & sfx : end sub
    a( )
end sub

sub Copies( )
    dim as Counted k
    dim as IntFn b = function[ byval k ]( byval x as long ) as long : return x + k.v : end function
    dim as IntFn c2 = b
    dim as IntFn d
    d = b
    b = nullptr
    d = @Sq
    print "copies", live
end sub

sub Empty( )
    dim as IntFn f
    if f = nullptr then print "empty1"
    if f then print "bad" else print "empty2"
    f = @Sq
    if f <> nullptr then print "set1"
    if f then print "set2"
    dim as IntFn g = move( f )
    if f = nullptr then print "moved", g( 6 )
end sub

sub Bound( )
    dim as Dog d
    d.nm = "rex"
    dim as Animal ptr pa = @d
    dim as Act a = @d.Speak
    a( )
    dim as Act b = @pa->Speak
    b( )
    dim as Counter cn
    dim as IntFn bf = @cn.Bump
    bf( 2 ) : bf( 3 )
    print cn.n, bf( 0 )
end sub

Calls( )
print "live", live
Copies( )
print "live", live
Empty( )
Bound( )
print Apply( 4, function( byval v as long ) as string : return "[" & v & "]" : end function )
dim as long k3 = 5
print Apply( 2.5, function[ byval k3 ]( byval v as double ) as double : return v * k3 : end function )
'' 'delegate' is contextual: a name everywhere it is not before 'sub' or 'function' in a type.
sub NamedDelegate( byval delegate as long )
    print "name"; delegate
end sub
NamedDelegate( 7 )
