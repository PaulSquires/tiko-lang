'' Sum types: what a declaration and a 'match' over one refuse.
enum Shape
    Round( r as float64 )
    Rect( w as float64, h as float64 )
    Empty
end enum

enum Bad1
    A( x as long )
    B( byval y as long )
end enum

enum Bad2
    C( )
    D( z as long )
end enum

enum Bad3
    E( p as long, p as long )
end enum

sub Inner( )
    enum Local
        L( v as long )
    end enum
end sub

function Area( byref x as Shape ) as float64
    return match x
        Round( r ) => r
        Rect( w, h ) => w * h
    end match
end function

sub Show( byref x as Shape )
    match x
        case Circle( r )  : print r
        case Rect( w )    : print w
        case else         : print "x"
    end match
    match x
        case Round( any ) : print "round"
        case Round( r )   : print r
        case else         : print "x"
    end match
    match ( x, x )
        case ( Empty, any ) : print "b"
        case else           : print "c"
    end match
end sub
