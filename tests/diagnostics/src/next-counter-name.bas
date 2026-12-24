namespace N
    dim shared z as long
end namespace
dim z as long, i as long, j as long
for N.z = 1 to 2 : next N.z
for N.z = 1 to 2 : next
for N.z = 1 to 2 : next z
for z = 1 to 2 : next N.z
for i = 1 to 2 : next j
for i = 1 to 2 : next i
for i = 1 to 2 : for j = 1 to 2 : next j, i
