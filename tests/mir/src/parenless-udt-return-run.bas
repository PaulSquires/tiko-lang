'' 'return MkU' -- A PAREN-LESS CALL returned out of a function whose UDT result has a copy
'' constructor copied the PROCEDURE'S CODE BYTES into the result: its address was the source.
'' 'function = MkU' too. Each must equal the parenthesised form, and every object made is
'' destroyed (live 0).
type U
    as long v
    as string s
    declare constructor( )
    declare constructor( byref r as const U )
    declare destructor( )
end type
dim shared as long nlive
constructor U( ) : v = 7 : s = "s" : nlive += 1 : end constructor
constructor U( byref r as const U ) : v = r.v : s = r.s : nlive += 1 : end constructor
destructor U( ) : nlive -= 1 : end destructor
function MkU( ) as U
    dim as U x
    return x
end function
function A( ) as U
    return MkU
end function
function B( ) as U
    return MkU( )
end function
function C( ) as U
    function = MkU
end function
print A( ).v; A( ).s, B( ).v; B( ).s, C( ).v; C( ).s
print "live"; nlive
