'' A UDT source whose casts yield ANOTHER UDT does not reach T through them. fbc-modern 1.20
'' refuses each: 181 by assignment (lines 34-36), 24 as an initialiser (37-38). tiko took any
'' UDT cast as a rescue and copied S's bytes into the T -- a T owning a string crashed.
'' A cast to a type DERIVED from T is no rescue either. Accepted: a constructor or 'let' taking
'' what the cast yields, and a cast to T itself.
type Other : as long v : end type
type Base0 : as long k : end type
type Kid extends Base0 : as long z : end type
type Plain : as long k : end type
type Owns : as string s : declare constructor( byval o as Other ) : end type
constructor Owns( byval o as Other ) : s = "o" & o.v : end constructor
type LetO : as long k : declare operator let( byval o as Other ) : end type
operator LetO.let( byval o as Other ) : k = o.v : end operator
type S
    as long n
    declare operator cast( ) as Other
    declare operator cast( ) as Kid
end type
operator S.cast( ) as Other
    dim as Other o : o.v = n : return o
end operator
operator S.cast( ) as Kid
    dim as Kid t : t.k = n : return t
end operator

dim as S sv
dim as Plain p
dim as Owns w = sv
dim as Base0 b
dim as LetO lo
dim as Kid kk = sv
lo = sv

p = sv
w = sv
b = sv
dim as Plain p2 = sv
dim as Base0 b2 = sv
