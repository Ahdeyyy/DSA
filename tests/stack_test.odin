package tests

import "../stack"
import "core:testing"

@(test)
stack_push_test :: proc(t: ^testing.T) {
	s := stack.stack(int)
	stack.push(&s, 2)
	testing.expect(t, stack.peek(&s) == 2)

}


@(test)
stack_pop_test :: proc(t: ^testing.T) {
	s := stack.stack(int)
	stack.push(&s, 2)
	stack.push(&s, 1)
	stack.pop(&s)
	testing.expect(t, stack.peek(&s) == 2)

}

@(test)
stack_peek_test :: proc(t: ^testing.T) {
	s := stack.stack(int)
	stack.push(&s, 2)
	testing.expect(t, stack.peek(&s) == 2)

}

@(test)
stack_is_empty_test :: proc(t: ^testing.T) {
	s := stack.stack(int)
	stack.push(&s, 1)
	testing.expect(t, stack.is_empty(&s) == false)
	stack.pop(&s)
	testing.expect(t, stack.is_empty(&s) == true)

}
