'' TEXT TARGETS TAKE A TYPE'S STRING CAST AND NO OTHER: fbc's 181, 24 and 20. tiko stopped on TKO0994.
type U : v as long : declare operator cast( ) as long : end type
operator U.cast( ) as long : return v : end operator
type P : v as long : end type
type S : v as long : declare operator cast( ) as string : declare operator cast( ) as long : end type
operator S.cast( ) as string : return "s" : end operator
operator S.cast( ) as long : return 1 : end operator
dim as U u1 : dim as P p1 : dim as S s1
dim as zstring * 8 z : dim as wstring * 8 w : dim as zstring ptr zp = @z
*zp = u1                                          '' 10
z = u1                                            '' 11
w = u1                                            '' 12
z &= u1                                           '' 13
dim as zstring * 8 z1 = u1                        '' 14
zp[ 0 ] = u1                                      '' 15
*zp = p1                                          '' 16
dim as zstring * 8 z2 = p1                        '' 17
*zp = s1 : z = s1 : w = s1 : z &= s1 : dim as zstring * 8 z3 = s1
