'' A FIELD LIST THAT PUTS A STRING INTO A NUMBER (fbc issue #519). fbc 1.10.1: line 12
'' compiles and drops the string, line 13 is error 24, line 14 error 7, line 15 error 24;
'' tiko stored the literal's address in the field. Lines 16 on are accepted by both.
type Vec
	x as integer
	y as integer
end type
type Named
	n as integer
	s as string * 8
end type
dim v1 as Vec = ( "A" )
dim v2 as Vec = ( 1, "A" )
dim v3 as Vec = ( "A", 2 )
dim n1 as Named = ( 4, 5 )
dim ok1 as Vec = ( 1, 2 )
dim ok2 as Named = ( 3, "abc" )
dim as zstring ptr zp = @"H"
dim ok3 as Vec = ( *zp, 2 )
print ok1.x; ok2.s; ok3.x
