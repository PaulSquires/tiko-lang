'' What does not convert to or from a delegate, and what does not compare.
type IntFn as delegate function( byval x as long ) as long
type Act as delegate sub( )
function Half( byval x as double ) as double
    return x / 2
end function
type Box
    as long n
    declare sub Poke( )
end type
sub Box.Poke( ) : n += 1 : end sub
sub Make( )
    dim as long n = 1
    dim as Act a = sub[ byref n ]( ) : n += 1 : end sub
    a( )
end sub
dim as IntFn f = @Half
dim as IntFn g
dim as function( byval x as long ) as long p = g
if f = g then print "same"
dim as Box b
dim as sub( ) ps = @b.Poke
dim as Act ok = @b.Poke
