// binary-trees: allocate, walk and free many perfect binary trees.
package main

import "core:fmt"
import "core:os"
import "core:strconv"

Node :: struct {
	left, right: ^Node,
}

bottom_up :: proc(depth: int) -> ^Node {
	t := new(Node)
	if depth > 0 {
		t.left = bottom_up(depth - 1)
		t.right = bottom_up(depth - 1)
	}
	return t
}

check :: proc(t: ^Node) -> int {
	if t.left == nil {
		return 1
	}
	return 1 + check(t.left) + check(t.right)
}

delete_tree :: proc(t: ^Node) {
	if t.left != nil {
		delete_tree(t.left)
		delete_tree(t.right)
	}
	free(t)
}

main :: proc() {
	n := 10
	if len(os.args) > 1 {
		n, _ = strconv.parse_int(os.args[1])
	}
	min_depth := 4
	max_depth := max(n, min_depth + 2)
	stretch := max_depth + 1

	t := bottom_up(stretch)
	fmt.printf("stretch tree of depth %d\t check: %d\n", stretch, check(t))
	delete_tree(t)

	long_lived := bottom_up(max_depth)
	for depth := min_depth; depth <= max_depth; depth += 2 {
		iterations := 1 << uint(max_depth - depth + min_depth)
		sum := 0
		for _ in 0 ..< iterations {
			t = bottom_up(depth)
			sum += check(t)
			delete_tree(t)
		}
		fmt.printf("%d\t trees of depth %d\t check: %d\n", iterations, depth, sum)
	}
	fmt.printf("long lived tree of depth %d\t check: %d\n", max_depth, check(long_lived))
	delete_tree(long_lived)
}
