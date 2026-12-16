extends Node

var current_stage: int = 0
var practice: bool = false
var start_frame: int = 0

var screen_stack = ScreenStack.new()

@onready var stages_lookup = [
	"res://stages/stage_1.tscn",
]

func is_screen_stack_empty() -> bool:
	return screen_stack.is_empty()

func push_screen(screen: String) -> void:
	screen_stack.push(screen)

func pop_screen() -> String:
	return screen_stack.pop()

func current_screen() -> String:
	return screen_stack.peek()

func clear_screen() -> void:
	screen_stack.clear()
	
func start_stage(stage_number: int) -> void:
	if (stage_number < 0 or stage_number >= stages_lookup.size()):
		return
	current_stage = stage_number
	get_tree().paused = false
	get_tree().call_deferred(
		"change_scene_to_file",
		stages_lookup[stage_number]
	)

func next_stage() -> void:
	if current_stage + 1 < stages_lookup.size():
		start_stage(current_stage + 1)
	else:
		get_tree().paused = false
		clear_screen()
		get_tree().call_deferred(
			"change_scene_to_file",
			"res://menu/main_menu.tscn"
		)

func restart_stage() -> void:
	start_stage(current_stage)
