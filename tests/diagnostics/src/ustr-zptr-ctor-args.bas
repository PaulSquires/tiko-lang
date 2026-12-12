'' A ustring meets no 'zstring ptr' constructor -- as a call's argument or in 'new' -- and a
'' 'ustring * N' meets no character pointer at all, a 'wstring ptr' either. fbc-modern 1.20
'' refuses each refused line here: 24 for a 'dim' and wherever a 'ustring * N' meets a
'' 'wstring ptr', else 58 for an argument and 99 for 'new' and 'T( )'.
'' Refused: lines 37-48. Accepted: a var-len ustring into a 'wstring ptr' constructor, a
'' string or a literal into a 'zstring ptr' one, and another constructor of the set.
type FZ
    as string s
    declare constructor( byval p as zstring ptr )
end type
constructor FZ( byval p as zstring ptr ) : s = *p : end constructor
type FW
    as string s
    declare constructor( byval p as wstring ptr )
end type
constructor FW( byval p as wstring ptr ) : s = *p : end constructor
type C2
    as string s
    declare constructor( byval p as zstring ptr )
    declare constructor( byval k as int32 )
end type
constructor C2( byval p as zstring ptr ) : s = "p" : end constructor
constructor C2( byval k as int32 ) : s = "k" : end constructor
type Holder
    as int32 z
    declare sub m( byval f as FZ )
end type
sub Holder.m( byval f as FZ ) : end sub
sub takeFZ( byval f as FZ ) : end sub
sub takeRC( byref f as const FZ ) : end sub
sub takeFW( byval f as FW ) : end sub
sub takeC2( byval f as C2 ) : end sub
dim as ustring u = "u"
dim as ustring * 6 ux = "x"
dim as Holder h

takeFZ( u )
takeRC( u )
takeC2( u )
h.m( u )
takeFZ( u & "x" )
dim as FZ ptr p1 = new FZ( u )
dim as FZ ptr p2 = new FZ( ux )
dim as FZ d1 = ux
dim as FW d2 = ux
dim as FZ d3 = FZ( ux )
takeFW( ux )
dim as FW ptr p3 = new FW( ux )

takeFW( u )
dim as FW d4 = u
dim as FW ptr p4 = new FW( u )
takeFZ( "lit" )
dim as string sn = "n"
takeFZ( sn )
takeC2( 3 )
