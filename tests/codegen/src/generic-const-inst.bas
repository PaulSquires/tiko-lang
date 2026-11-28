'' generic-const-inst.bas -- see ../generic-const-inst-run.test
type Box( of T )
    as T v
    declare const function Get( ) as T
    declare sub SetV( byval x as T )
end type
function Box( of T ).Get( ) as T
    return v
end function
sub Box( of T ).SetV( byval x as T )
    v = x
end sub
type R
    as Box( of long ) bx
end type
sub ShowBox( byref a as const Box( of long ) )
    print "get"; a.Get( )
end sub
sub ShowR( byref r as const R )
    ShowBox( r.bx )
    print "field get"; r.bx.Get( )
end sub
dim as R r
r.bx.SetV( 7 )
ShowR( r )
