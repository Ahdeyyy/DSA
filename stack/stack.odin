package stack

import "../node"
import "core:hash"

// stack is a data structure that allows only push and pop
// push adds an element to the top of the stack
// pop removes an element from the top of the stack
// peek returns the data of the element at the top of the stack

Stack :: struct($T: typeid) {
	head: ^node.Node(T),
	len:  int,
}

make_stack :: proc($T: typeid) -> Stack(T) {
	stack: Stack(T)
	return stack
}


peek :: proc(s: ^Stack($T)) -> T {
	return s.head.data
}

pop :: proc(s: ^Stack($T)) -> T {
	d := peek(s)

	s.head = s.head.next

	return d
}


push :: proc(s: ^Stack($T), data: T) {
	h := new(node.Node(T))
	h.data = data
	h.next = s.head

	s.head = h
}
