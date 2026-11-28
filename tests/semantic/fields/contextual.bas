'' contextual.bas -- RFC 0020: every name it adds, used as an ordinary FreeBASIC name.
''
'' F2: visitfields is not reserved, and a user symbol of that name shadows it. F1: 'fields' is
'' a derive word only on a 'derive' line in a type body. 'Visit' is a library's member name,
'' never the compiler's. Plain FreeBASIC, so fbc 1.20 is the oracle. Its trace must NEVER change.

enum Words explicit
    visitfields = 1
    fields = 2
    visit = 3
end enum

type Rec
    as long fields                    '' a field called fields
    as long visitfields
    declare sub Visit( byval n as long )
end type
sub Rec.Visit( byval n as long )
    print "Rec.Visit"; n; fields; visitfields
end sub

'' a user procedure named like the intrinsic, with the intrinsic's arity
sub visitfields( byref r as Rec, byval n as long )
    print "user visitfields"; n
    r.Visit( n )
end sub

'' a type whose body uses 'derive' as an ordinary field next to 'fields': still a field
type Other
    as long derive
    as long fields
end type

dim as Rec r
r.fields = 7
r.visitfields = 8
visitfields( r, 3 )
dim as long fields_ = Words.fields
print "enum"; Words.visitfields; fields_; Words.visit
dim as Other o
o.derive = 1 : o.fields = 2
print "Other"; o.derive; o.fields
sub LocalFields( )
    dim as long fields = 11           '' a local called fields
    print "local fields"; fields
end sub
LocalFields( )
