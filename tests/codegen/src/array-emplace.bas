'' Array.Emplace( ): a new last element, default-constructed, filled in place through the reference
'' it returns -- over a TYPE (no copy, counts balanced), a scalar, a string, a move-only
'' UniquePtr and a nested Array. A slot written through Data( ) and never committed is reset.
#import "std/containers"
#import "std/memory"
using containers
dim shared as int32 ctors, copies, dtors
type Rec
    as string name
    as int32 n
    declare constructor( )
    declare constructor( byref o as Rec )
    declare destructor( )
end type
constructor Rec( ) : ctors += 1 : n = -1 : end constructor
constructor Rec( byref o as Rec ) : copies += 1 : name = o.name : n = o.n : end constructor
destructor Rec( ) : dtors += 1 : end destructor

scope
    dim as Array( of Rec ) recs
    for i as int32 = 1 to 3
        with recs.Emplace( )
            .name = "rec" & i
            .n = i
        end with
    next
    recs.Emplace( ).name = "direct"
    print recs.Count; " "; recs[ 0 ].name; recs[ 0 ].n; " "; recs[ 3 ].name; recs[ 3 ].n
    print "copies"; copies
end scope
print "ctor"; ctors; " copy"; copies; " dtor"; dtors

dim as Array( of int32 ) ints
ints.Emplace( ) = 7
ints.Emplace( ) += 5
print ints.Count; ints[ 0 ]; ints[ 1 ]

dim as Array( of string ) ss
ss.Emplace( ) = "hello"
ss.Emplace( ) &= "x"
print ss.Count; " "; ss[ 0 ]; " "; ss[ 1 ]

'' a slot written through Data( ) and never committed is reset
dim as Array( of int32 ) d
d.Reserve( 4 )
d.Data( )[ 0 ] = 99
print d.Emplace( ); d[ 0 ]

dim as Array( of memory.UniquePtr( of Rec ) ) ups
ups.Emplace( ).Reset( new Rec )
print ups.Count; " has"; ups[ 0 ].Get( ) <> 0

dim as Array( of Array( of int32 ) ) nested
nested.Emplace( ).Push( 1 )
nested.Emplace( ).Push( 2 )
print nested.Count; nested[ 1 ][ 0 ]
