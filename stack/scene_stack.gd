class_name ScreenStack
extends RefCounted

var stack: Array[String] = []

func push(screen: String) -> void:
	stack.push_back(screen)

func pop() -> String:
	if (stack.is_empty()):
		return ""
	return stack.pop_back()

func peek() -> String:
	if (stack.is_empty()):
		return ""
	return stack.back()

func is_empty() -> bool:
	return stack.is_empty()

func clear() -> void:
	stack.clear()

func size() -> int:
	return stack.size()
