type T : x as long : end type
enum E : A : end enum
type S8 as string * 8
operator +( byval a as T, byval b as long ) as long : return 1 : end operator
operator -( byval a as E ) as long : return 1 : end operator
declare operator +( byval a as long, byval b as long ) as long
declare operator +( byref a as zstring, byref b as long ) as long
declare operator =( byref a as string, byref b as string ) as boolean
declare operator -( byval a as T ptr, byval b as long ) as long
declare operator not( byval a as long ) as long
declare operator len( byref a as string ) as long
