// spectral-norm: the spectral norm of an infinite matrix, by the power method.
package main

import "core:fmt"
import "core:math"
import "core:os"
import "core:strconv"

a :: proc(i, j: int) -> f64 {
	return 1.0 / f64((i + j) * (i + j + 1) / 2 + i + 1)
}

mult_av :: proc(v, av: []f64) {
	for i in 0 ..< len(v) {
		sum := 0.0
		for j in 0 ..< len(v) {
			sum += a(i, j) * v[j]
		}
		av[i] = sum
	}
}

mult_atv :: proc(v, atv: []f64) {
	for i in 0 ..< len(v) {
		sum := 0.0
		for j in 0 ..< len(v) {
			sum += a(j, i) * v[j]
		}
		atv[i] = sum
	}
}

mult_atav :: proc(v, atav, tmp: []f64) {
	mult_av(v, tmp)
	mult_atv(tmp, atav)
}

main :: proc() {
	n := 100
	if len(os.args) > 1 {
		n, _ = strconv.parse_int(os.args[1])
	}
	u := make([]f64, n)
	v := make([]f64, n)
	tmp := make([]f64, n)
	defer delete(u)
	defer delete(v)
	defer delete(tmp)
	for &x in u {
		x = 1.0
	}
	for _ in 0 ..< 10 {
		mult_atav(u, v, tmp)
		mult_atav(v, u, tmp)
	}
	vbv, vv := 0.0, 0.0
	for i in 0 ..< n {
		vbv += u[i] * v[i]
		vv += v[i] * v[i]
	}
	fmt.printf("%.9f\n", math.sqrt(vbv / vv))
}
