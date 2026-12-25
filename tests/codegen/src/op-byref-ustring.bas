'' A user operator, a cast and a function returning BYREF a ustring: a byref parameter writes through it.
type Vec
    dim as ustring s
    declare operator cast( ) byref as ustring
    declare function Me_( ) byref as ustring
end type
operator Vec.cast( ) byref as ustring : return s : end operator
function Vec.Me_( ) byref as ustring : return s : end function
operator abs( byref v as Vec ) byref as ustring : return v.s : end operator
operator -( byref v as Vec ) byref as ustring : return v.s : end operator
operator *( byref v as Vec ) byref as ustring : return v.s : end operator
operator +( byref v as Vec, byref w as Vec ) byref as ustring : return w.s : end operator
sub bang( byref x as ustring ) : x &= "!" : end sub
sub show( byval x as ustring ) : print x : end sub
dim as Vec u, v : v.s = "a"
bang( abs( v ) ) : bang( -v ) : bang( *v ) : bang( u + v ) : print v.s
bang( v.Me_( ) ) : bang( cast( ustring, v ) ) : bang( v ) : print v.s
show( abs( v ) ) : show( *v ) : show( u + v )
