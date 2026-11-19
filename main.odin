package main

import "core:fmt"
import "stack"

main :: proc() {

	s := stack.make_stack(int)

	stack.push(&s, 1)
	stack.push(&s, 2)
	stack.push(&s, 3)

	p := stack.peek(&s)
	fmt.println(p)
	stack.pop(&s)
	p = stack.peek(&s)
	fmt.println(p)


}
