'' 'wstring( n, c )' and a non-constant 'wchr( )' feeding a ustring: each wide result is
'' parked in a temporary and released with fb_WstrDelete after the consumer, as fbc does.
'' No other wide producer is in this file, so any fb_WstrDelete in the IR is one of theirs;
'' before the fix there was none. The run half is ustring-wide-temp-leak-run.
sub F( byref w as wstring, byval n as integer )
    dim as ustring a = wstring( n, 117 )
    dim as ustring b = wchr( n, 66 )
    dim as ustring c = w & wstring( 3, 65 )
    a = wstring( n, w )
    b = wchr( n )
    c = w & wchr( n )
end sub
F( "x", 70 )
