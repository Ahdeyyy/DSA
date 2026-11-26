package tests

import "../linked_list"
import "core:testing"

@(test)
linked_list_insertion_test :: proc(t: ^testing.T) {
	list := linked_list.make_list(int)
	linked_list.list_push(&list, 1)
	testing.expect(t, linked_list.list_get_at(&list, 0).data == 1)
}

@(test)
linked_list_deletion_head_test :: proc(t: ^testing.T) {
	list := linked_list.make_list(int)
	linked_list.list_push(&list, 1)
	linked_list.list_push(&list, 2)
	linked_list.list_delete(&list, 0)
	testing.expect(t, linked_list.list_get_at(&list, 0).data == 2)
}

@(test)
linked_list_deletion_test :: proc(t: ^testing.T) {
	list := linked_list.make_list(int)
	linked_list.list_push(&list, 1)
	linked_list.list_push(&list, 2)
	linked_list.list_delete(&list, 1)
	testing.expect(t, linked_list.list_get_at(&list, 0).data == 1)
}

@(test)
linked_list_traversal_test :: proc(t:^testing.T) {
	list := linked_list.make_list(int)
	linked_list.list_push(&list, 1)
	linked_list.list_push(&list, 2)
	testing.expect(t,linked_list.list_get_at(&list, 1).data == 2)
}