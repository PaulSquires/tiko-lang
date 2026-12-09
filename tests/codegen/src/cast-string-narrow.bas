'' fbc #524: 'cast( string, x )' over a constant, a zstring or a 'string * N' is a temporary
'' STRING, the value 'dim t as string = x' has (fbc 1.10 refuses all of these as error 20).
const KS = "ks"
dim as zstring * 8 z = "zz"
dim as string * 3 f = "ab"
dim as string t = f
print "[" & cast( string, "lit" ) & "]"
print "[" & cast( string, KS ) & "]"
print "[" & cast( string, z ) & "]"; len( cast( string, z ) )
print "[" & cast( string, f ) & "]"; len( cast( string, f ) ) = len( t ); cast( string, f ) = t
dim as string s = cast( string, z ) & cast( string, KS )
print s
print "--"
