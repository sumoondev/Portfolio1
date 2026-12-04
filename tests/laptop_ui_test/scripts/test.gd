extends Node3D

@onready var sub_viewport: SubViewport = $SubViewport
@onready var screen_ui: Control = $SubViewport/ScreenUI

var mouse_locked: bool = false

func _ready():
	mouse_locked = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if not mouse_locked:
		return
	
	if event is InputEventMouseMotion:
		screen_ui.cursor_pos += event.relative
		screen_ui.cursor_pos.x = clamp(screen_ui.cursor_pos.x, 0.0, sub_viewport.size.x - 16)
		screen_ui.cursor_pos.y = clamp(screen_ui.cursor_pos.y, 0.0, sub_viewport.size.y - 28)
		
		screen_ui.update_cursor()
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT or event.button_index == MOUSE_BUTTON_RIGHT or event.button_index == MOUSE_BUTTON_WHEEL_UP or event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			var mouse_event = InputEventMouseButton.new()
			mouse_event.button_index = event.button_index
			mouse_event.pressed = event.pressed
			mouse_event.position = screen_ui.cursor_pos
			mouse_event.global_position = screen_ui.cursor_pos
			
			sub_viewport.push_input(mouse_event)

func _on_screen_ui_exit() -> void:
	mouse_locked = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
