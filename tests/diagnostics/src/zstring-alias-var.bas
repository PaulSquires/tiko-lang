'' A VARIABLE TYPED THROUGH AN ALIAS OF A BARE ZSTRING OR WSTRING (fbc issue #526). fbc
'' 1.10.1 compiles lines 6 and 7 to one byte -- room for the terminator alone -- while the
'' direct form is its error 28. A field and a pointer through the alias stay legal.
type Z as zstring
type W as wstring
dim zz as Z
static ww as W
type T
	c as Z
end type
dim t as T
dim p as Z ptr
dim byref r as Z = *p
print sizeof( t )
