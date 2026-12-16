extends Popup

@onready var next_stage_button: Button = $VBoxContainer/NextStageButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	next_stage_button.grab_focus.call_deferred()	
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()

func show_stage_clear() -> void:
	GlobalManager.push_screen("stage_clear")
	show()
	get_tree().paused = true

func _on_next_stage_button_pressed() -> void:
	GlobalManager.pop_screen()
	GlobalManager.next_stage()
