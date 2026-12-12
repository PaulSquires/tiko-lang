'' A 'string * N' or a 'wstring * N' handed to a 'zstring ptr' constructor, by 'dim', 'new',
'' 'T( x )', and a byval / byref UDT argument. fbc-modern 1.20 passes a 'string * N' as a
'' terminated copy written back right after the call, and a 'wstring * N' as a narrow copy.
type FZ
    as string s
    declare constructor( byval p as zstring ptr )
end type
constructor FZ( byval p as zstring ptr )
    s = "z(" & *p & ")" & len( *p )
    if len( *p ) > 0 then p[0] = asc( "M" )
end constructor
type FW
    as string s
    declare constructor( byval p as wstring ptr )
end type
constructor FW( byval p as wstring ptr )
    s = "w(" & *p & ")" & len( *p )
    if len( *p ) > 0 then p[0] = asc( "N" )
end constructor
sub takeFZ( byval f as FZ )
    print f.s; " ";
end sub
sub takeRZ( byref f as const FZ )
    print f.s; " ";
end sub
sub inproc( )
    dim as string * 4 lf = "ab"
    dim as wstring * 4 lw = "cd"
    dim as FZ x = lf, y = lw
    print x.s; " "; y.s; " "; lf; "|"; str( lw ); "|"
end sub

dim as string * 5 fa(3) = { "pq", "rst", "uv", "wx" }
dim as wstring * 6 wa(3) = { "kl", "mno", "ef", "gh" }
dim as FZ a = fa(0), b = wa(0)
print a.s; " "; b.s; " "; fa(0); "|"; str( wa(0) ); "|"
dim as FZ c = fa(1), d = fa(1)
print c.s; " "; d.s
dim as FZ ptr p = new FZ( fa(2) ), q = new FZ( wa(1) )
print p->s; " "; q->s; " "; fa(2); "|"; str( wa(1) ); "|"
delete p : delete q
print FZ( fa(3) ).s; " "; fa(3); "|"; FZ( wa(2) ).s
takeFZ( fa(0) ) : takeFZ( wa(3) ) : takeRZ( fa(1) ) : takeRZ( wa(3) ) : print fa(0); "|"; fa(1); "|"
dim as FW e = fa(2) : print e.s; " "; fa(2); "|"
inproc( )
