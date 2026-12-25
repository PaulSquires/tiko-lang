enum EE : e1 = 1 : end enum
type up
    as long x
    declare operator cast( ) as zstring ptr
    declare sub m( )
end type
type us
    as long x
    declare operator cast( ) as string
    declare sub m( )
end type
type u0
    as long x
    declare sub m( )
end type
sub up.m( )
    print cast( long, this )
    print cast( EE, this )
    dim as long a( 1 ) = { this, this }
    dim as EE e( 1 ) = { this, this }
    print using "##"; this
end sub
sub us.m( )
    print cast( long, this )
    print cast( zstring ptr, this )
    dim as double d( 1 ) = { this, this }
end sub
sub u0.m( )
    print cast( string, this )
    print cast( double, this )
    dim as long a( 1 ) = { this, this }
    dim as string s( 1 ) = { this, this }
    print using "##"; this
end sub
dim as long l
print using "##"; @l
