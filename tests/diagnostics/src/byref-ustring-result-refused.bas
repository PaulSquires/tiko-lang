type U8 as ustring * 8
type U5 as ustring * 5
dim shared as U8 g
dim shared as ustring v
function f1( ) as U8 : return g : end function
function f2( ) byref as ustring * 8 : return g : end function
function f3( ) byref as U8 : return "text" : end function
function f4( ) byref as U8 : return v : end function
function f5( ) byref as U8 : dim as U8 l : return l : end function
function f6( ) byref as const U8 : return g : end function
f6( ) = "x"
type T
    as U8 u
    declare operator cast( ) byref as U8
end type
operator T.cast( ) byref as U8 : return u : end operator
