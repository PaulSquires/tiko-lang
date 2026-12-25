'' A string appended to itself, and assigned from itself, through two names.
sub AddTo( byref a as string, byref b as string )
    a &= b
end sub
sub AddToU( byref a as ustring, byref b as ustring )
    a &= b
end sub
function AllOf( byref s as string, byref c as string ) as boolean
    for i as integer = 1 to len( s )
        if mid( s, i, 1 ) <> c then return false
    next
    return true
end function
for n as integer = 1 to 5000 step 37
    dim as string s = string( n, "x" ), fill
    AddTo( s, s )
    fill = string( n, "!" )
    if (len( s ) <> n * 2) orelse (AllOf( s, "x" ) = false) then print "string"; n : exit for
    dim as ustring u = string( n, "x" ), v
    AddToU( u, u )
    v = string( n, "!" )
    if (len( u ) <> n * 2) orelse (AllOf( u, "x" ) = false) then print "ustring"; n : exit for
next

'' from the middle of itself, through a zstring pointer
dim as string t = "abcdefghij"
t &= *cptr( zstring ptr, strptr( t ) + 7 )
print t
t = *cptr( zstring ptr, strptr( t ) + 3 )
print t
dim as ustring q = "abcdefghij"
#ifdef TIKO_OS_WINDOWS
    q = *cptr( wstring ptr, strptr( q ) + 4 )
#else
    q = mid( q, 5 )                 '' a wstring is UTF-32 there, and no ustring's text is one
#endif
print q
print "done"

'' TRIM of a string made of the pattern only
print "["; rtrim( "abab", "ab" ); "] ["; trim( "abab", "ab" ); "] ["; ltrim( "abab", "ab" ); "]";
print " ["; rtrim( "xabab", "ab" ); "] ["; trim( "abxab", "ab" ); "] ["; rtrim( "babab", "ab" ); "]"
print "["; rtrim( "abab", any "ab" ); "] ["; rtrim( wstr( "abab" ), wstr( "ab" ) ); "] ["; rtrim( "aaa", "aa" ); "]"
