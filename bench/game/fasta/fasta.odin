// fasta: generate DNA sequences by copying and by weighted random selection.
package main

import "core:bufio"
import "core:os"
import "core:strconv"

LINE :: 60
IM :: 139968
IA :: 3877
IC :: 29573

ALU :: "GGCCGGGCGCGGTGGCTCACGCCTGTAATCCCAGCACTTTGG" +
	"GAGGCCGAGGCGGGCGGATCACCTGAGGTCAGGAGTTCGAGA" +
	"CCAGCCTGGCCAACATGGTGAAACCCCGTCTCTACTAAAAAT" +
	"ACAAAAATTAGCCGGGCGTGGTGGCGCGCGCCTGTAATCCCA" +
	"GCTACTCGGGAGGCTGAGGCAGGAGAATCGCTTGAACCCGGG" +
	"AGGCGGAGGTTGCAGTGAGCCGAGATCGCGCCACTGCACTCC" +
	"AGCCTGGGCGACAGAGCGAGACTCCGTCTCAAAAA"

Freq :: struct {
	c: u8,
	p: f64,
}

IUB := [?]Freq{
	{'a', 0.27}, {'c', 0.12}, {'g', 0.12}, {'t', 0.27},
	{'B', 0.02}, {'D', 0.02}, {'H', 0.02}, {'K', 0.02},
	{'M', 0.02}, {'N', 0.02}, {'R', 0.02}, {'S', 0.02},
	{'V', 0.02}, {'W', 0.02}, {'Y', 0.02},
}

HOMO_SAPIENS := [?]Freq{
	{'a', 0.3029549426680}, {'c', 0.1979883004921},
	{'g', 0.1975473066391}, {'t', 0.3015094502008},
}

seed := 42

rnd :: proc() -> f64 {
	seed = (seed * IA + IC) % IM
	return 1.0 * f64(seed) / IM
}

repeat_fasta :: proc(w: ^bufio.Writer, s: string, n: int) {
	n := n
	doubled := make([]u8, len(s) + LINE)
	defer delete(doubled)
	copy(doubled, s)
	copy(doubled[len(s):], s[:LINE])
	line: [LINE + 1]u8
	pos := 0
	for n > 0 {
		count := min(n, LINE)
		copy(line[:], doubled[pos:pos + count])
		line[count] = '\n'
		bufio.writer_write(w, line[:count + 1])
		pos += count
		if pos > len(s) {
			pos -= len(s)
		}
		n -= count
	}
}

random_fasta :: proc(w: ^bufio.Writer, table: []Freq, n: int) {
	n := n
	cum: [16]f64
	p := 0.0
	for f, i in table {
		p += f.p
		cum[i] = p
	}
	last := len(table) - 1
	line: [LINE + 1]u8
	for n > 0 {
		count := min(n, LINE)
		for i in 0 ..< count {
			r := rnd()
			j := 0
			for j < last && r >= cum[j] {
				j += 1
			}
			line[i] = table[j].c
		}
		line[count] = '\n'
		bufio.writer_write(w, line[:count + 1])
		n -= count
	}
}

main :: proc() {
	n := 1000
	if len(os.args) > 1 {
		n, _ = strconv.parse_int(os.args[1])
	}
	w: bufio.Writer
	bufio.writer_init(&w, os.to_writer(os.stdout), 1 << 16)
	defer bufio.writer_destroy(&w)

	bufio.writer_write_string(&w, ">ONE Homo sapiens alu\n")
	repeat_fasta(&w, ALU, n * 2)
	bufio.writer_write_string(&w, ">TWO IUB ambiguity codes\n")
	random_fasta(&w, IUB[:], n * 3)
	bufio.writer_write_string(&w, ">THREE Homo sapiens frequency\n")
	random_fasta(&w, HOMO_SAPIENS[:], n * 5)
	bufio.writer_flush(&w)
}
