'' A WIDE TEMPORARY FEEDING A USTRING IS RELEASED. 'wstring( n, c )' and a non-constant
'' 'wchr( ... )' return a uint16* the caller owns; fbc parks it in a temporary and calls
'' fb_WstrDelete after the consumer:
''
''     TMP = fb_WstrFill1( 4000, 117 );  vr = fb_WstrToUStr( TMP );
''     fb_UStrInit( &U, -1, vr, -1, 0 );  fb_WstrDelete( TMP );
''
'' tiko-lang emitted the call and dropped the pointer, so 'dim as ustring u = wstring( 4000,
'' 117 )' in a loop grew PagefileUsage from 4 MB to 824 MB over 100,000 passes. Each sink
'' below runs 100,000 times and must not grow the process by more than 512 KB: fixed, the
'' most any grew was 28 KB (fbc's: 28 KB); broken, the least was 'init wchr' at 1840 KB.
'' 'wstr( n )', which was already released, is the control. Windows only:
'' K32GetProcessMemoryInfo.

type PMC
    cb as ulong
    PageFaultCount as ulong
    PeakWorkingSetSize as uinteger
    WorkingSetSize as uinteger
    QuotaPeakPagedPoolUsage as uinteger
    QuotaPagedPoolUsage as uinteger
    QuotaPeakNonPagedPoolUsage as uinteger
    QuotaNonPagedPoolUsage as uinteger
    PagefileUsage as uinteger
    PeakPagefileUsage as uinteger
end type

extern "windows" lib "kernel32"
    declare function GetCurrentProcess( ) as any ptr
    declare function K32GetProcessMemoryInfo( byval h as any ptr, byval p as PMC ptr, byval cb as ulong ) as long
end extern

function Mem( ) as uinteger
    dim as PMC p
    p.cb = sizeof( PMC )
    K32GetProcessMemoryInfo( GetCurrentProcess( ), @p, sizeof( PMC ) )
    return p.PagefileUsage
end function

const PASSES = 100000
dim shared as uinteger m0

sub Report( byref what as string )
    dim as uinteger m1 = Mem( )
    if m1 > m0 + 512 * 1024 then
        print what; " grew"; (m1 - m0) \ 1024; " KB"
    else
        print what; " flat"
    end if
end sub

sub Exercise( byval n as integer, byref w as wstring )
    dim as ustring d

    m0 = Mem( )
    for i as integer = 1 to PASSES
        dim as ustring u = wstr( n + i )
    next
    Report( "init wstr" )

    m0 = Mem( )
    for i as integer = 1 to PASSES
        dim as ustring u = wstring( n, 117 )
    next
    Report( "init wstring fill1" )

    m0 = Mem( )
    for i as integer = 1 to PASSES
        d = wstring( n, 117 )
    next
    Report( "assign wstring fill1" )

    m0 = Mem( )
    for i as integer = 1 to PASSES
        dim as ustring u = wstring( n, w )
    next
    Report( "init wstring fill2" )

    m0 = Mem( )
    for i as integer = 1 to PASSES
        dim as ustring u = wchr( n, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80 )
    next
    Report( "init wchr" )

    m0 = Mem( )
    for i as integer = 1 to PASSES
        d = wchr( n, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80 )
    next
    Report( "assign wchr" )

    m0 = Mem( )
    for i as integer = 1 to PASSES
        dim as ustring u = w & wstring( n, 65 )
    next
    Report( "init concat" )

    m0 = Mem( )
    for i as integer = 1 to PASSES
        d = w & wstring( n, 65 )
    next
    Report( "assign concat" )

    print len( d ); asc( d, 1 ); asc( d, 2 )
end sub

Exercise( 400, "x" )
