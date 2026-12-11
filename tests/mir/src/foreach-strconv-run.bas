'' 'for each e as D' over strings of another flavour, every pair of six: var-len narrow and
'' UTF-16, 'zstring * 5', 'wstring * 5', 'string * 5', 'ustring * 5'. Each loop must build what
'' 'dim as D d = element' builds -- truncated, space-filled, widened, narrowed -- and prints ok.
'' fbc-modern 1.20 gets the fixed-length destinations wrong in its own loop (' 0 0'), so the
'' declaration is the measure. Then the same from a type's 'operator cast( ) as string'.

dim shared as string a_s(1)
dim shared as ustring a_u(1)
dim shared as zstring * 5 a_z(1)
dim shared as wstring * 5 a_w(1)
dim shared as string * 5 a_f(1)
dim shared as ustring * 5 a_x(1)
sub Fill( )
    a_s(0) = "ab" : a_s(1) = "cdefgh"
    a_u(0) = "ab" : a_u(1) = "cdefgh"
    a_z(0) = "ab" : a_z(1) = "cdefgh"
    a_w(0) = "ab" : a_w(1) = "cdefgh"
    a_f(0) = "ab" : a_f(1) = "cdefgh"
    a_x(0) = "ab" : a_x(1) = "cdefgh"
end sub
Fill( )
scope
    dim as ustring r1, r2
    dim as string d0 = a_u(0)
    dim as string d1 = a_u(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string in a_u
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok s<-u"
    else
        print "BAD s<-u "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string d0 = a_z(0)
    dim as string d1 = a_z(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string in a_z
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok s<-z"
    else
        print "BAD s<-z "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string d0 = a_w(0)
    dim as string d1 = a_w(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string in a_w
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok s<-w"
    else
        print "BAD s<-w "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string d0 = a_f(0)
    dim as string d1 = a_f(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string in a_f
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok s<-f"
    else
        print "BAD s<-f "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string d0 = a_x(0)
    dim as string d1 = a_x(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string in a_x
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok s<-x"
    else
        print "BAD s<-x "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring d0 = a_s(0)
    dim as ustring d1 = a_s(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring in a_s
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok u<-s"
    else
        print "BAD u<-s "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring d0 = a_z(0)
    dim as ustring d1 = a_z(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring in a_z
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok u<-z"
    else
        print "BAD u<-z "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring d0 = a_w(0)
    dim as ustring d1 = a_w(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring in a_w
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok u<-w"
    else
        print "BAD u<-w "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring d0 = a_f(0)
    dim as ustring d1 = a_f(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring in a_f
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok u<-f"
    else
        print "BAD u<-f "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring d0 = a_x(0)
    dim as ustring d1 = a_x(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring in a_x
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok u<-x"
    else
        print "BAD u<-x "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as zstring * 5 d0 = a_s(0)
    dim as zstring * 5 d1 = a_s(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as zstring * 5 in a_s
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok z<-s"
    else
        print "BAD z<-s "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as zstring * 5 d0 = a_u(0)
    dim as zstring * 5 d1 = a_u(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as zstring * 5 in a_u
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok z<-u"
    else
        print "BAD z<-u "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as zstring * 5 d0 = a_w(0)
    dim as zstring * 5 d1 = a_w(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as zstring * 5 in a_w
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok z<-w"
    else
        print "BAD z<-w "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as zstring * 5 d0 = a_f(0)
    dim as zstring * 5 d1 = a_f(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as zstring * 5 in a_f
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok z<-f"
    else
        print "BAD z<-f "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as zstring * 5 d0 = a_x(0)
    dim as zstring * 5 d1 = a_x(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as zstring * 5 in a_x
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok z<-x"
    else
        print "BAD z<-x "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as wstring * 5 d0 = a_s(0)
    dim as wstring * 5 d1 = a_s(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as wstring * 5 in a_s
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok w<-s"
    else
        print "BAD w<-s "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as wstring * 5 d0 = a_u(0)
    dim as wstring * 5 d1 = a_u(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as wstring * 5 in a_u
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok w<-u"
    else
        print "BAD w<-u "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as wstring * 5 d0 = a_z(0)
    dim as wstring * 5 d1 = a_z(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as wstring * 5 in a_z
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok w<-z"
    else
        print "BAD w<-z "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as wstring * 5 d0 = a_f(0)
    dim as wstring * 5 d1 = a_f(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as wstring * 5 in a_f
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok w<-f"
    else
        print "BAD w<-f "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as wstring * 5 d0 = a_x(0)
    dim as wstring * 5 d1 = a_x(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as wstring * 5 in a_x
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok w<-x"
    else
        print "BAD w<-x "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string * 5 d0 = a_s(0)
    dim as string * 5 d1 = a_s(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string * 5 in a_s
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok f<-s"
    else
        print "BAD f<-s "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string * 5 d0 = a_u(0)
    dim as string * 5 d1 = a_u(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string * 5 in a_u
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok f<-u"
    else
        print "BAD f<-u "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string * 5 d0 = a_z(0)
    dim as string * 5 d1 = a_z(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string * 5 in a_z
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok f<-z"
    else
        print "BAD f<-z "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string * 5 d0 = a_w(0)
    dim as string * 5 d1 = a_w(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string * 5 in a_w
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok f<-w"
    else
        print "BAD f<-w "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as string * 5 d0 = a_x(0)
    dim as string * 5 d1 = a_x(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as string * 5 in a_x
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok f<-x"
    else
        print "BAD f<-x "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring * 5 d0 = a_s(0)
    dim as ustring * 5 d1 = a_s(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring * 5 in a_s
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok x<-s"
    else
        print "BAD x<-s "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring * 5 d0 = a_u(0)
    dim as ustring * 5 d1 = a_u(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring * 5 in a_u
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok x<-u"
    else
        print "BAD x<-u "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring * 5 d0 = a_z(0)
    dim as ustring * 5 d1 = a_z(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring * 5 in a_z
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok x<-z"
    else
        print "BAD x<-z "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring * 5 d0 = a_w(0)
    dim as ustring * 5 d1 = a_w(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring * 5 in a_w
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok x<-w"
    else
        print "BAD x<-w "; r2; " dim "; r1
    end if
end scope
scope
    dim as ustring r1, r2
    dim as ustring * 5 d0 = a_f(0)
    dim as ustring * 5 d1 = a_f(1)
    r1 = "<" & d0 & ">" & str( len( d0 ) ) & "<" & d1 & ">" & str( len( d1 ) )
    for each e as ustring * 5 in a_f
        r2 &= "<" & e & ">" & str( len( e ) )
    next
    if r1 = r2 then
        print "ok x<-f"
    else
        print "BAD x<-f "; r2; " dim "; r1
    end if
end scope
type Src
    as int32 n
    declare operator cast( ) as string
end type
operator Src.cast( ) as string
    return "src" & n
end operator
dim as Src srcs(1)
srcs(0).n = 1 : srcs(1).n = 22
for each z as zstring * 5 in srcs
    print z; len( z );
next
print
