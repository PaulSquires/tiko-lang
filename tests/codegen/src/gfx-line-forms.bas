'' LINE without a first point: 'line -( x, y )', 'line step -( x, y )' and 'line im, ...' start at the pen,
'' which is one for the screen and every image. A hash of the pixels and the pen after each; fbc's.
screenres 40, 40, 32, , -1
dim shared as any ptr im
im = imagecreate( 40, 40, 0 )
sub show( byref nm as string )
    dim as ulong h = 2166136261
    for y as integer = 0 to 39 : for x as integer = 0 to 39
        h = (h xor (point( x, y ) and &hFFFFFF)) * 16777619
        h = (h xor (point( x, y, im ) and &hFFFFFF)) * 16777619
    next : next
    print #1, nm; " "; hex( h ); pointcoord( 0 ); pointcoord( 1 )
end sub
open cons for output as #1
line ( 5, 5 ) - ( 6, 6 ), &hFF0000 : show( "first" )
line step -( 1, 2 ), &h00FF00 : show( "step -" )
line -( 20, 9 ), &h0000FF : show( "-" )
line - step( 3, 4 ), &hFFFF00 : show( "- step" )
line step - step( 3, 4 ), &h00FFFF : show( "step - step" )
line step( 1, 1 ) - ( 30, 3 ), &hFF00FF : show( "step( )" )
line im, -( 3, 4 ), &hFF8000 : show( "im, -" )
line im, step -( 12, 14 ), &h0080FF : show( "im, step -" )
line im, - step( 5, 2 ), &h80FF00 : show( "im, - step" )
line im, step( 1, 1 ) - step( 5, 6 ), &h8000FF, b : show( "im, step( ) - step( ), b" )
line -( 2, 30 ), &hABCDEF, bf : show( "-, bf" )
line im, -( 39, 0 ), &h123456, , &hF0F0 : show( "im, -, style" )
pset im, ( 7, 8 ), &hFFFFFF : line -( 10, 30 ), &h777777 : show( "pset im, line -" )
imagedestroy im
