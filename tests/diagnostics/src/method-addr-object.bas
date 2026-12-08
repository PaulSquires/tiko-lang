'' TKO1310: the address of a method taken through an object. fbc 1.10.1 refuses each
'' starred line (17, or 24 for procptr and a function); the rest it accepts.
type Btn
    as integer x = 5
    declare sub Clicked( )
    declare static sub SClicked( )
    declare function Get( ) as integer
    declare function R( ) byref as integer
    declare property BP( ) byref as integer
    declare sub Go( )
end type
sub Btn.Clicked( ) : end sub
sub Btn.SClicked( ) : end sub
function Btn.Get( ) as integer : return 7 : end function
function Btn.R( ) byref as integer : return x : end function
property Btn.BP( ) byref as integer : return x : end property
sub Btn.Go( )
    dim as any ptr a = @this.Clicked                ' *
    dim as any ptr b = @Clicked
    dim as any ptr c = procptr( Clicked )
end sub
dim as Btn b
dim as Btn ptr pb = @b
dim as any ptr h1 = @b.Clicked                      ' *
dim as any ptr h2 = @pb->Clicked                    ' *
dim as any ptr h3 = @( b.Clicked )                  ' *
dim as any ptr h4 = procptr( b.Clicked )            ' *
dim as any ptr h5 = @b.SClicked                     ' *
dim as any ptr h6 = @b.Get                          ' *
dim as any ptr k1 = @Btn.Clicked
dim as any ptr k2 = procptr( Btn.Clicked )
dim as sub( ) k3 = @Btn.SClicked
dim as integer ptr k4 = @b.BP
dim as integer ptr k5 = @b.x
