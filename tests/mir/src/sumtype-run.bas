'' Sum types (claude-docs docs/tiko-comparison/SUMTYPES-0.2.0.md): an 'enum' whose members carry
'' fields, built, copied, assigned, moved and taken apart by 'match'. Expected output in
'' tests/mir/sumtype-run.test, each line checked by hand.

enum Shape
    Round( r as float64 )
    Rect( w as float64, h as float64 )
    Label( s as ustring )
    Empty
end enum

function Area( byref x as Shape ) as float64
    return match x                              '' no 'else': the variants are a closed set
        Round( r )   => 3 * r * r
        Rect( w, h ) => w * h
        Label( any ) => -1
        Empty        => 0
    end match
end function

sub Show( byref x as Shape )
    match x
        case Rect( w, h ) if w = h : print "square"; w
        case Rect( w, h )          : print w; " x"; h
        case Round( any )          : print "round"
        case Label( t )            : print "label "; t
        case Empty                 : print "empty"
    end match
end sub

dim as Shape a = Round( 2.5 ), b = Rect( 2, 3 ), c = Shape.Label( "hi" ), d = Empty, e
print sizeof( Shape )
print Area( a ); Area( b ); Area( c ); Area( d ); Area( e )
Show( a ) : Show( b ) : Show( c ) : Show( d ) : Show( Rect( 4, 4 ) )
print ( d = Empty ), ( a = Empty ), ( a = Round ), ( b = Shape.Rect )
a = c                                           '' another variant: old payload dropped
Show( a )
dim as Shape m = move( a )                      '' a is left as the first variant
Show( m ) : Show( a )

'' Generic sums, payloads with structors.
type Counted
    as long v
    declare constructor( )
    declare constructor( byref rhs as Counted )
    declare destructor( )
end type
dim shared as long nlive
constructor Counted( ) : nlive += 1 : end constructor
constructor Counted( byref rhs as Counted ) : nlive += 1 : v = rhs.v : end constructor
destructor Counted( ) : nlive -= 1 : end destructor

enum Opt( of T )
    Nothing_
    Just( value as T )
    declare const function HasValue( ) as boolean
end enum
function Opt( of T ).HasValue( ) as boolean
    return match this
        Just( any ) => true
        Nothing_    => false
    end match
end function

enum Res( of T, E )
    Bad( reason as E )
    Good( value as T )
end enum

function Find( byval id as long ) as Opt( of ustring )
    dim as ustring nm = "ada"
    if id = 7 then return Just( nm )
    return Nothing_                             '' target-typed: Nothing_( of ustring )
end function

sub Scope1( )
    dim as Counted k : k.v = 5
    dim as Opt( of Counted ) x = Just( k )
    dim as Opt( of Counted ) y = x
    match y
        case Just( q ) : print "v"; q.v
        case Nothing_  : print "none"
    end match
    y = Nothing_( of Counted )( )               '' an assignment is not target-typed
    x = y
    y = Just( k )
    dim as Opt( of Counted ) z = move( y )
    print "live inside"; nlive
end sub
Scope1( )
print "live after"; nlive

print Find( 7 ).HasValue( ), Find( 1 ).HasValue( )
match ( Find( 7 ), Find( 2 ) )
    case ( Just( p ), Just( q ) ) : print p; " and "; q
    case ( Just( p ), Nothing_( ) ): print p; " alone"
    case ( Nothing_( ), any )     : print "no first"
end match
dim as long seven = 7
dim as ustring why = "no"
dim as Res( of long, ustring ) r1 = Good( of long, ustring )( seven ), r2 = Bad( of long, ustring )( why )
print sizeof( Res( of longint, ustring ) )
for i as long = 1 to 2
    dim as Res( of long, ustring ) rr = iif( i = 1, r1, r2 )
    match rr
        case Good( n ) : print "good"; n
        case Bad( w )  : print "bad "; w
    end match
next

'' A sum inside a sum; a nested payload-less variant is written with '( )'.
enum Outer
    Wrap( inner as Opt( of long ) )
    Bare
end enum
dim as Opt( of long ) none7 = Nothing_
dim as Outer o1 = Wrap( Just( seven ) ), o2 = Wrap( none7 ), o3 = Bare
for i as long = 1 to 3
    dim as Outer oo = iif( i = 1, o1, iif( i = 2, o2, o3 ) )
    print match oo
        Wrap( Just( x ) )   => x
        Wrap( Nothing_( ) ) => -1
        Bare                => -2
    end match
next

'' A payload-less variant returned bare out of a non-generic function: a paren-less call.
function Pick( byval i as long ) as Shape
    if i = 1 then return Rect( 1, 2 )
    return Empty
end function
Show( Pick( 1 ) ) : Show( Pick( 0 ) )
