// k-nucleotide: count every k-nucleotide of the third sequence, k = 1 2 3 4 6 12 18.
package main

import "core:bufio"
import "core:fmt"
import "core:io"
import "core:os"
import "core:slice"
import "core:strings"

Counts :: map[u64]u32

code_of :: proc(c: u8) -> u64 {
	switch c {
	case 'A': return 0
	case 'C': return 1
	case 'G': return 2
	case:     return 3
	}
}

LETTERS := "ACGT"

count_all :: proc(seq: []u8, k: int) -> (counts: Counts) {
	mask: u64 = ~u64(0) if k == 32 else (u64(1) << uint(2 * k)) - 1
	key: u64 = 0
	for c in seq[:k - 1] {
		key = (key << 2) | code_of(c)
	}
	for c in seq[k - 1:] {
		key = ((key << 2) | code_of(c)) & mask
		counts[key] += 1
	}
	return
}

Entry :: struct {
	key:   u64,
	count: u32,
}

write_frequencies :: proc(out: io.Writer, seq: []u8, k: int) {
	counts := count_all(seq, k)
	defer delete(counts)
	entries := make([dynamic]Entry, 0, len(counts))
	defer delete(entries)
	for key, count in counts {
		append(&entries, Entry{key, count})
	}
	slice.sort_by(entries[:], proc(x, y: Entry) -> bool {
		if x.count != y.count {
			return x.count > y.count
		}
		return x.key < y.key
	})
	total := f64(len(seq) - k + 1)
	name: [32]u8
	for e in entries {
		for j in 0 ..< k {
			name[j] = LETTERS[(e.key >> uint(2 * (k - 1 - j))) & 3]
		}
		fmt.wprintf(out, "%s %.3f\n", string(name[:k]), 100.0 * f64(e.count) / total)
	}
	io.write_string(out, "\n")
}

write_count :: proc(out: io.Writer, seq: []u8, frag: string) {
	counts := count_all(seq, len(frag))
	defer delete(counts)
	key: u64 = 0
	for i in 0 ..< len(frag) {
		key = (key << 2) | code_of(frag[i])
	}
	fmt.wprintf(out, "%d\t%s\n", counts[key], frag)
}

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
	input := read_all(os.stdin)
	defer delete(input)

	// the sequence after the ">THREE" header line, upper-cased, newlines dropped
	i := 0
	for !strings.has_prefix(string(input[i:]), ">THREE") {
		i += slice.linear_search(input[i:], '\n') or_else len(input) - i
		i += 1
	}
	i += slice.linear_search(input[i:], '\n') or_else len(input) - i
	i += 1
	n := 0
	for ; i < len(input); i += 1 {
		if input[i] != '\n' {
			input[n] = input[i] & ~u8(0x20)
			n += 1
		}
	}
	seq := input[:n]

	w: bufio.Writer
	bufio.writer_init(&w, os.to_writer(os.stdout))
	defer bufio.writer_destroy(&w)
	out := bufio.writer_to_writer(&w)

	write_frequencies(out, seq, 1)
	write_frequencies(out, seq, 2)
	write_count(out, seq, "GGT")
	write_count(out, seq, "GGTA")
	write_count(out, seq, "GGTATT")
	write_count(out, seq, "GGTATTTTAATT")
	write_count(out, seq, "GGTATTTTAATTTATAGT")
	bufio.writer_flush(&w)
}
