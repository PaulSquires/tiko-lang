'' A LITERAL WITH A UNICODE ESCAPE, PASSED TO 'byval as DWSTRING', IS WIDENED WHEN IT GOES TO
'' THE 'wstring ptr' CONSTRUCTOR. Measured on fbc-modern (and fbc 1.10.1), for this file:
''
''     _ZN7AFXNOVA8DWSTRINGC1EPw( &TMP$9556$0, (uint16*)L"\xE8A5\x0000" );
''     ADDS( &TMP$9556$0 );
''
'' fbc prints 'in AddS len= 1 u0=E8A5'. tiko picked the same constructor and passed the NARROW
'' global, whose bytes are the escape's spelling: DWSTRING read '\uE8A5...' as UTF-16 until a
'' zero pair and printed a length between 84 and 92. That is PsToolbar's
'' 'PsToolbar_AddItem( hTB, kind, !"\uE8A5", "New", id )' -- every glyph drew as CJK.
''
'' AfxNova is no longer bundled with tiko, so DWSTRING is reproduced here: its namespace (the
'' mangled name), its 'extends wstring', its constructor set (DWSTRING.bi, BSTRING's among
'' them) and its LEN. Only what the call needs does any work.
'' Probed with fbc 1.10.1: the same 'C1EPw' call, and 'in AddS len=1 u0=E8A5' (its len is a ulong).
namespace AfxNova
type BSTRING_ as BSTRING
type DWSTRING extends wstring
    m_pBuffer as wstring ptr
    declare constructor
    declare constructor( byref wszStr as const wstring )
    declare constructor( byval pwszStr as wstring ptr )
    declare constructor( byref ansiStr as string, byval nCodePage as ulong = 0 )
    declare constructor( byref dws as DWSTRING )
    declare constructor( byref bs as BSTRING_ )
    declare constructor( byval nChars as long, byref wszFill as const wstring )
    declare constructor( byval n as longint )
    declare constructor( byval n as double )
    declare destructor
    declare operator cast( ) byref as const wstring
    declare function vptr( ) as wstring ptr
    declare sub Assign( byval pw as const wstring ptr )
end type
type BSTRING extends wstring
    m_bstr as wstring ptr
    declare constructor
    declare constructor( byref bs as BSTRING )
    declare constructor( byref dws as DWSTRING )
    declare constructor( byref wszStr as const wstring )
    declare constructor( byval pwszStr as wstring ptr )
    declare constructor( byref ansiStr as string = "", byval nCodePage as ulong = 0 )
    declare constructor( byval nChars as long, byref wszFill as const wstring )
    declare constructor( byval n as longint )
    declare constructor( byval n as double )
end type
sub DWSTRING.Assign( byval pw as const wstring ptr )
    dim as integer n = 0
    if pw then n = len( *pw )
    deallocate( m_pBuffer )
    m_pBuffer = callocate( ( n + 1 ) * sizeof( wstring ) )
    if n then *m_pBuffer = *pw
end sub
constructor DWSTRING
    Assign( 0 )
end constructor
constructor DWSTRING( byref wszStr as const wstring )
    Assign( @wszStr )
end constructor
constructor DWSTRING( byval pwszStr as wstring ptr )
    Assign( pwszStr )
end constructor
constructor DWSTRING( byref ansiStr as string, byval nCodePage as ulong = 0 )
    dim as wstring * 1024 w = ansiStr
    Assign( @w )
end constructor
constructor DWSTRING( byref dws as DWSTRING )
    Assign( dws.m_pBuffer )
end constructor
constructor DWSTRING( byref bs as BSTRING_ )
    Assign( 0 )
end constructor
constructor DWSTRING( byval nChars as long, byref wszFill as const wstring )
    Assign( 0 )
end constructor
constructor DWSTRING( byval n as longint )
    Assign( 0 )
end constructor
constructor DWSTRING( byval n as double )
    Assign( 0 )
end constructor
destructor DWSTRING
    deallocate( m_pBuffer )
end destructor
operator DWSTRING.cast( ) byref as const wstring
    return *m_pBuffer
end operator
function DWSTRING.vptr( ) as wstring ptr
    return m_pBuffer
end function
private operator len( byref dws as DWSTRING ) as ulong
    return len( *dws.m_pBuffer )
end operator
end namespace
using AfxNova

function AddS( byval Glyph as DWSTRING ) as long
    dim as wstring ptr pw = Glyph.vptr
    print "  in AddS len="; len( Glyph ); " u0="; hex( (*pw)[0] )
    return len( Glyph )
end function
print "stmt only:"
AddS( !"\uE8A5" )
