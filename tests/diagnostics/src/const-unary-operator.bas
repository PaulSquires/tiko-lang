type P : n as long : end type
type Q : g as long : end type
dim shared gp as P
operator *( byref a as P ) as long : return a.n : end operator
operator ->( byref a as Q ) byref as P : return gp : end operator
operator -( byref a as P ) as long : a.n = 9 : return 1 : end operator
operator not( byref a as P ) as long : a.n = 9 : return 1 : end operator
type E extends P : z as long : end type
type CP : n as long : end type
operator *( byref a as const CP ) as long : return a.n : end operator
operator -( byref a as const CP ) as long : return 1 : end operator
dim e0 as E, q0 as Q
dim c as const P = ( 5 )
dim pc as const P ptr = @c
dim cq as const Q = q0
dim ec as const E = e0
dim k as const CP = ( 5 )
dim v as P
dim l as long
l = *c
l = -c
l = not c
l = -*pc
l = cq->n
cq->n = 5
l = -ec
l = -( c )
print -c
l = *k
l = -k
l = -v
l = *v
l = q0->n
q0->n = 5
