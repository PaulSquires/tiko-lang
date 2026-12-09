'' A variable read in its own initialiser (fbc issue #521). fbc compiles the DIM forms
'' and reads the uninitialised slot; tiko refuses them (TKO1152). 'var' and 'const' start
'' after their initialiser, as in fbc, so naming themselves is error 42 (TKO0743).
type T
    a as integer
end type
sub s( )
    dim i as integer = i
    dim byref r as integer = r
    dim j as integer = j + 1
    dim t1 as T = ( t1.a )
    dim arr( 2 ) as integer = { 1, arr( 0 ), 3 }
    var v = v
    '' Legal: none of these reads the value.
    dim n as integer = sizeof( n ) + len( n )
    dim p as any ptr = @p
    dim q as any ptr = varptr( q )
    var k = 1, m = k + 1
end sub
const C = C
