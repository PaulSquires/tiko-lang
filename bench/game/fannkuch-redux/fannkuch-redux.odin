// fannkuch-redux: the most pancake flips over all permutations of 0..n-1.
package main

import "core:fmt"
import "core:os"
import "core:strconv"

fannkuch :: proc(n: int) -> (max_flips: int, checksum: int) {
	perm, perm1, count: [16]int
	perm_count := 0
	r := n
	for i in 0 ..< n {
		perm1[i] = i
	}
	for {
		for r != 1 {
			count[r - 1] = r
			r -= 1
		}
		perm = perm1
		flips := 0
		for k := perm[0]; k != 0; k = perm[0] {
			k2 := (k + 1) >> 1
			for i in 0 ..< k2 {
				perm[i], perm[k - i] = perm[k - i], perm[i]
			}
			flips += 1
		}
		max_flips = max(max_flips, flips)
		checksum += flips if perm_count % 2 == 0 else -flips
		for {
			if r == n {
				return
			}
			perm0 := perm1[0]
			for i in 0 ..< r {
				perm1[i] = perm1[i + 1]
			}
			perm1[r] = perm0
			count[r] -= 1
			if count[r] > 0 {
				break
			}
			r += 1
		}
		perm_count += 1
	}
}

main :: proc() {
	n := 7
	if len(os.args) > 1 {
		n, _ = strconv.parse_int(os.args[1])
	}
	max_flips, checksum := fannkuch(n)
	fmt.printf("%d\nPfannkuchen(%d) = %d\n", checksum, n, max_flips)
}
