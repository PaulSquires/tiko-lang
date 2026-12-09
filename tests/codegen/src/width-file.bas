'' fbc #517: 'width #n [, w]', 'width( #n )' and 'width( "dev" )' -- none of the file forms parsed --
'' and the query forms (no width) take no -e check, where fbc 1.10 aborted on the width they return.
open "build/.widthfile.txt" for output as #1
print width( #1 )
width #1, 20
print width( #1 )
print #1, "0123456789012345678901234567890123456789"
width #1
print width( #1 )
close #1
print width( "lpt1:" )
width "lpt1:", 40
print width( "lpt1:" )
print err
open "build/.widthfile.txt" for input as #2
dim l as string
while not eof( 2 ) : line input #2, l : print "[" & l & "]" : wend
close #2
