package linked_list

import "../node"
import "core:fmt"
import "core:thread"


LinkedList :: struct($T: typeid) {
	head: ^node.Node(T),
	len:  int,
}

make_list :: proc($T: typeid) -> LinkedList(T) {
	list: LinkedList(T)
	return list
}

list_get_at :: proc(l: ^LinkedList($T), pos: int) -> ^node.Node(T) {
	if pos > l.len {
		return nil
	}

	i := 0

	temp := l.head

	for i != pos {
		temp = temp.next
		i += 1
	}

	return temp
}

list_push :: proc(l: ^LinkedList($T), data: T) {
	if l.head == nil {
		h := new(node.Node(T))
		h.data = data
		l.head = h
		return
	}

	temp := l.head

	for {
		if temp.next == nil {
			n := new(node.Node(T))
			n.data = data
			temp.next = n
			break
		}
		temp = temp.next
	}

	l.len += 1

}

list_insert_at :: proc(l: ^LinkedList($T), pos: int, data: T) {

	if pos > l.len + 1 {
		return
	}
	// case 1: inserting at the head
	// create a new node point it's next to the previous thread
	//
	h := new(node.Node(T))
	h.data = data
	if pos == 0 {
		h.next = l.head
		l.head = h
		return
	}

	// case 2: inserting anywhere else
	// create a new node, store the prev element at tha pos in a temp var,
	// point the next of the preceeding node to the new node at that position
	// point the next of the new node to the successor of the previous node
	//
	//
	prec_node := list_get_at(l, pos - 1)

	if prec_node == nil {
		return
	}

	succ_node := list_get_at(l, pos)


	prec_node.next = h
	h.next = succ_node

}

// deletes the element at position pos in the list
// pos must be within the bounds of the list
list_delete :: proc(l: ^LinkedList($T), pos: int) {
	if pos > l.len {
		return
	}

	// case 1: deleting the head
	//
	if pos == 0 {
		temp := l.head
		l.head = l.head.next
		free(l.head)
		return
	}
	// case 2: elements within the list
	//
	p := list_get_at(l, pos - 1)

	if p == nil {
		return
	}

	n := list_get_at(l, pos + 1)

	p.next = n

	free(list_get_at(l, pos))

}

print_list :: proc(l: ^LinkedList($T)) {
	temp := l.head

	for temp != nil {
		fmt.print(temp.data)
		if temp.next != nil {
			fmt.print("->")
		}
		temp = temp.next
	}
}
