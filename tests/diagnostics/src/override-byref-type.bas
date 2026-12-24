'' A BYREF RESULT IS OVERRIDDEN BY ITS OWN TYPE, or by one that extends it -- fbc error 225. A
'' caller through the base reads and writes the original type at the override's address.
type A extends object
    i as integer
end type
type B extends A
    j as integer
end type
type Other
    i as integer
end type
type P extends object
    declare virtual function f1( ) byref as long
    declare virtual function f2( ) byref as long
    declare virtual function f3( ) byref as long
    declare virtual function f4( ) byref as B
    declare virtual function f5( ) byref as A
    declare virtual function ok1( ) byref as long
    declare virtual function ok2( ) byref as long
    declare virtual function ok3( ) byref as A
    declare virtual function ok4( ) byref as const A
    declare virtual function ok5( ) byref as A ptr
end type
type C extends P
    declare function f1( ) byref as single override
    declare function f2( ) byref as string override
    declare function f3( ) byref as integer override
    declare function f4( ) byref as A override
    declare function f5( ) byref as Other override
    declare function ok1( ) byref as long override
    declare function ok2( ) byref as ulong override
    declare function ok3( ) byref as B override
    declare function ok4( ) byref as B override
    declare function ok5( ) byref as A ptr override
end type
'' An enum and the integer it is stored as are accepted, by reference and by value.
enum E1
    x1
end enum
type Q extends object
    declare virtual function ok6( ) byref as integer
    declare virtual function ok7( ) byref as E1
    declare virtual function ok8( ) as integer
end type
type R extends Q
    declare function ok6( ) byref as E1 override
    declare function ok7( ) byref as integer override
    declare function ok8( ) as E1 override
end type
