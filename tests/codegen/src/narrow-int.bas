'' Integer work FB promotes to INTEGER and keeps narrow: wraparound, division at the edges,
'' signed and unsigned compares, shifts, constant conversions. Each line ends in '|'.
dim as long a = 2147483647, b = -2147483648, k = 3, m1 = -1
dim as long r
r = a + 1 : print "n1:"; r; "|"
r = a * 2 : print "n2:"; r; "|"
r = b - 1 : print "n3:"; r; "|"
r = -b : print "n4:"; r; "|"
r = not a : print "n5:"; r; "|"
r = (a xor k) and &h7FFF : print "n6:"; r; "|"
r = b \ m1 : print "n7:"; r; "|"
r = b mod m1 : print "n8:"; r; "|"
r = b \ -1 : print "n9:"; r; "|"
r = b mod -1 : print "n10:"; r; "|"
r = -7 \ 2 : print "n11:"; r; "|"
r = (-7) mod 2 : print "n12:"; r; "|"
r = b \ 3 : print "n13:"; r; "|"
r = b mod 7 : print "n14:"; r; "|"
r = a shl 3 : print "n15:"; r; "|"
r = k shl 31 : print "n16:"; r; "|"
r = k shl 33 : print "n17:"; r; "|"
dim as short s = 32767
s = s + 1 : print "n18:"; s; "|"
dim as byte y = -1, z = 1
print "n19:"; (y < z); (y > z); "|"
dim as ubyte u = 200, v = 100
print "n20:"; (u > v); (u < v); "|"
dim as ulong ux = &hFFFFFFFFul, uy = 1
print "n21:"; (ux > uy); (ux = &hFFFFFFFFul); "|"
dim as ushort us = 65535
us = us + 1 : print "n22:"; us; "|"
dim as long cnt = 0
for i as long = 1 to 10
    if i * 3 > 20 then cnt += 1
    if (i and 1) = 0 then cnt += 100
next
print "n23:"; cnt; "|"
dim as ulong uq = &hFFFFFFF0ul
print "n24:"; uq \ 16; uq mod 16; "|"
dim as long big = 100000
print "n25:"; big * big; "|"
dim as long t = big * big : print "n26:"; t; "|"
