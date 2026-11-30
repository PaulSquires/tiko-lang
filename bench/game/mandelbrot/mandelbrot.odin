// mandelbrot: the Mandelbrot set as a 1-bit portable bitmap.
package main

import "core:fmt"
import "core:os"
import "core:strconv"

main :: proc() {
	n := 200
	if len(os.args) > 1 {
		n, _ = strconv.parse_int(os.args[1])
	}
	w, h := n, n
	row_bytes := (w + 7) / 8
	out := make([]u8, row_bytes * h)
	defer delete(out)
	p := 0
	for y in 0 ..< h {
		ci := 2.0 * f64(y) / f64(h) - 1.0
		acc, bits := 0, 0
		for x in 0 ..< w {
			cr := 2.0 * f64(x) / f64(w) - 1.5
			zr, zi, tr, ti := 0.0, 0.0, 0.0, 0.0
			i := 0
			for i < 50 && tr + ti <= 4.0 {
				zi = (zr + zr) * zi + ci
				zr = tr - ti + cr
				tr = zr * zr
				ti = zi * zi
				i += 1
			}
			acc = (acc << 1) | int(tr + ti <= 4.0)
			bits += 1
			if bits == 8 {
				out[p] = u8(acc)
				p += 1
				acc, bits = 0, 0
			}
		}
		if bits != 0 {
			out[p] = u8(acc << uint(8 - bits))
			p += 1
		}
	}
	fmt.printf("P4\n%d %d\n", w, h)
	os.write(os.stdout, out[:p])
}
