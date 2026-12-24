type T
    a as long
    declare sub m( )
end type
sub T.m( ) : end sub
function f1( byval k as long ) as T : dim r as T : return r : end function
f1.m( )
