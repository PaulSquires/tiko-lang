// reverse-complement: write the reverse complement of each DNA sequence.
package main

import "core:os"

LINE :: 60

// Reads f to EOF. Not os.read_entire_file: on Windows it sizes a pipe by
// PeekNamedPipe and returns only the bytes already buffered.
read_all :: proc(f: ^os.File) -> []u8 {
	buf := make([dynamic]u8, 1 << 20)
	n := 0
	for {
		if n == len(buf) {
			resize(&buf, 2 * len(buf))
		}
		got, err := os.read(f, buf[n:])
		n += got
		if got == 0 || err != nil {
			break
		}
	}
	return buf[:n]
}

main :: proc() {
	comp: [256]u8
	for i in 0 ..< 256 {
		comp[i] = u8(i)
	}
	from := "ACBDGHKMNSRUTWVYacbdghkmnsrutwvy"
	to   := "TGVHCDMKNSYAAWBRTGVHCDMKNSYAAWBR"
	for i in 0 ..< len(from) {
		comp[from[i]] = to[i]
	}

	input := read_all(os.stdin)
	defer delete(input)
	seq := make([]u8, len(input) + 1)
	defer delete(seq)
	out := make([]u8, len(input) + len(input) / LINE + 2)
	defer delete(out)

	o, i := 0, 0
	for i < len(input) {
		// header line, copied as is
		start := i
		for i < len(input) && input[i] != '\n' {
			i += 1
		}
		o += copy(out[o:], input[start:i])
		out[o] = '\n'
		o += 1
		i += 1
		// sequence lines up to the next header, newlines dropped
		s := 0
		for i < len(input) && input[i] != '>' {
			if input[i] != '\n' {
				seq[s] = input[i]
				s += 1
			}
			i += 1
		}
		// reversed and complemented, LINE to a line
		col := 0
		for s > 0 {
			s -= 1
			out[o] = comp[seq[s]]
			o += 1
			col += 1
			if col == LINE {
				out[o] = '\n'
				o += 1
				col = 0
			}
		}
		if col > 0 {
			out[o] = '\n'
			o += 1
		}
	}
	os.write(os.stdout, out[:o])
}
