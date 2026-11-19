package node

import "core:fmt"

Node :: struct($T: typeid) {
	data: T,
	next: ^Node(T),
}

make_node :: proc(data: $T) -> Node(T) {
	node: Node(T)
	node.data = data
	return node
}

print_node :: proc(node: Node($T)) {
	fmt.println(node.data)
}
