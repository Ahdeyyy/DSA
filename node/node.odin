package node

import "core:fmt"

Node :: struct($T: typeid) {
	data: T,
	next: ^Node(T),
}


node :: proc(data: $T) -> ^Node(T) {
	n := new(Node(T))
	n.data = data
	return n
}

remove :: proc(node: ^Node) {
	free(node)
}

print_node :: proc(node: Node($T)) {
	fmt.println(node.data)
}
