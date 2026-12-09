'' PRINT USING whose last value finds no field of its kind (fbc issue #513): the format is
'' freed with the last value and fb_PrintUsingEnd must not print from it afterwards. Written
'' to a file so the byte count is exact: fbc 1.10.1 writes one stray byte after the line end.
Open "printusinglast.txt" For Output As #1
Print #1, Using "#"; 5; "x"
Print #1, Using "## !"; 12; "y"; 7
Close #1
Open "printusinglast.txt" For Binary As #1
Print "bytes:"; Lof( 1 )
Close #1
Kill "printusinglast.txt"
Print Using "#"; 5; "x"
Print "--"
