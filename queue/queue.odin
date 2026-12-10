package queue

import "../node"
import "core:fmt"

Queue :: struct($T: typeid) {
	tail: ^node.Node(T),
	head: ^node.Node(T),
	len:  int,
}

queue :: proc($T: typeid) -> Queue(T) {
	q: Queue(T)
	return q
}

// insert the node at the tail of the queue or the head of the queue if the queue is not empty
enqueue :: proc(q: ^Queue($T), data: T) {

	n := node.node(data)

	if q.len == 0 {
		q.head = n
	} else if q.len == 1 {
		n.next = q.head
		q.tail = n
	} else {
		n.next = q.tail
		q.tail = n
	}

	q.len += 1
}

// removes the node at the head of the queue
dequeue :: proc(q: ^Queue($T)) -> Maybe(T) {


	if q.len == 0 {
		return nil
	}

	if q.len == 1 {
		d := q.head.data
		free(q.head)
		q.head = nil
		q.len -= 1
		return d
	}

	// traverse to the head

	curr := q.tail

	for curr.next != nil {

		if (curr.next == q.head) {
			prev := q.head
			ret := prev.data
			q.head = curr
			free(prev)
			q.len -= 1
			return ret
		}

		curr = curr.next
	}

	// should be unreachable
	assert(true, "I shouldn't be able to reach this")
	return nil

}

front :: proc(q: Queue($T)) -> Maybe(T) {
	if (q.head != nil) {
		return q.head.data
	} else {
		return nil
	}
}

is_empty :: proc(q: Queue($T)) -> bool {
	if (q.len == 0) {
		return true
	} else {
		return false
	}
}

print :: proc(q: Queue($T)) {
	if q.len == 0 {
		return
	}
	if q.len == 1 {
		fmt.printf("%v", q.head.data)
		fmt.printf("\n")
		return
	}

	curr := q.tail

	for curr != nil {
		fmt.printf("%v  ", curr.data)
		curr = curr.next
	}
	fmt.printf("\n")
}
