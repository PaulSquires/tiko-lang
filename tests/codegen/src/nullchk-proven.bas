'' Every dereference here is through a pointer LLVM can prove is not null -- the address
'' of a SHARED array -- so at -O2 the inline -exx null check folds away and fb_NullPtrChk
'' is never called (nullchk-inline-asm.test). PRIVATE, so once inlined no standalone body is
'' kept -- that one could not know p, and would rightly keep its check. The sum is printed.
dim shared as integer a( 0 to 255 )

private function total( byval p as integer ptr ) as integer
    dim as integer s = 0
    for i as integer = 0 to 255
        s += p[i]
    next
    return s
end function

for i as integer = 0 to 255
    a( i ) = i and 7
next
print total( @a( 0 ) )
