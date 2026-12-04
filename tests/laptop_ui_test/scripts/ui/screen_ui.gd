extends Control

signal exit

@onready var profile_button: Button = $VBoxContainer/PanelContainer/HBoxContainer/Profile
@onready var project_button: Button = $VBoxContainer/PanelContainer/HBoxContainer/Project
@onready var about_button: Button = $VBoxContainer/PanelContainer/HBoxContainer/About
@onready var support_button: Button = $VBoxContainer/PanelContainer/HBoxContainer/Support

@onready var cursor: Sprite2D = $Cursor
var cursor_pos: Vector2 = Vector2.ZERO

func update_cursor():
	cursor.position = cursor_pos

func _on_profile_pressed() -> void:
	profile_button.button_pressed = true
	project_button.button_pressed = false
	about_button.button_pressed = false
	support_button.button_pressed = false

func _on_project_pressed() -> void:
	project_button.button_pressed = true
	profile_button.button_pressed = false
	about_button.button_pressed = false
	support_button.button_pressed = false

func _on_about_pressed() -> void:
	about_button.button_pressed = true
	profile_button.button_pressed = false
	project_button.button_pressed = false
	support_button.button_pressed = false

func _on_support_pressed() -> void:
	support_button.button_pressed = true
	profile_button.button_pressed = false
	project_button.button_pressed = false
	about_button.button_pressed = false

func _on_close_pressed() -> void:
	exit.emit()
