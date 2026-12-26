'' '@r = p' over text references, and '@r' taking each text's own length. See the .test.
type Z4 as zstring * 4
type W4 as wstring * 4
dim as Z4 z = "abc"
dim as zstring * 12 z2 = "longer text"
dim byref rz as Z4 = z
@rz = @z2 : print rz; len( rz )
rz = "0123456789" : print z; " "; z2
dim as W4 w = "wxy"
dim as wstring * 12 w2 = "wide longer"
dim byref rw as W4 = w
@rw = @w2 : print rw; len( rw )
dim as zstring ptr zp = @"literal"
dim byref rp as zstring = *zp
@rp = @"another" : print rp; " "; *zp
