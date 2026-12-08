package stack

import "../node"

// stack is a data structure that allows only push and pop
// push adds an element to the top of the stack
// pop removes an element from the top of the stack
// peek returns the data of the element at the top of the stack
Stack :: struct($T: typeid) {
	head: ^node.Node(T),
	len:  int,
}

stack :: proc($T: typeid) -> Stack(T) {
	stack: Stack(T)
	return stack
}


peek :: proc(s: ^Stack($T)) -> T {
	return s.head.data
}

pop :: proc(s: ^Stack($T)) -> T {
	d := peek(s)

	s.head = s.head.next
	s.len -= 1

	return d
}

push :: proc(s: ^Stack($T), data: T) {
	h := node.node(data)
	h.next = s.head
	s.len += 1
	s.head = h
}

is_empty :: proc(s: ^Stack($T)) -> bool {
	if s.len == 0 {
		return true
	} else {
		return false
	}
}