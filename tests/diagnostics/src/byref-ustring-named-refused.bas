type U8 as ustring * 8
declare sub f( byref a as U8 )
declare sub g( byval a as U8 )
declare sub h( byref a as ustring * 8 )
dim as ustring t
dim as wstring * 8 w
f( "lit" )
f( t )
f( w )
