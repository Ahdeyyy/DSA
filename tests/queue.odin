package tests

import "../queue"
import "core:testing"


@(test)
queue_enqueue_test :: proc(t: ^testing.T) {
	q := queue.queue(int)
	queue.enqueue(&q, 2)
	testing.expect(t, queue.front(q) == 2)
}

@(test)
queue_dequeue_test :: proc(t: ^testing.T) {
	q := queue.queue(int)
	queue.enqueue(&q, 2)
	testing.expect(t, queue.front(q) == 2)
	queue.dequeue(&q)
	testing.expect(t, queue.front(q) == nil)

}

@(test)
queue_front_test :: proc(t: ^testing.T) {
	q := queue.queue(int)
	testing.expect(t, queue.front(q) == nil)
	queue.enqueue(&q, 2)
	testing.expect(t, queue.front(q) == 2)

}

@(test)
queue_is_empty_test :: proc(t: ^testing.T) {
	q := queue.queue(int)
	testing.expect(t, queue.is_empty(q) == true)
	queue.enqueue(&q, 3)
	testing.expect(t, queue.is_empty(q) == false)

}
