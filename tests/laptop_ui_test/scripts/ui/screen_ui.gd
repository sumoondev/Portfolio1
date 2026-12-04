extends Control

signal exit

@onready var profile_button: Button = $VBoxContainer/PanelContainer/HBoxContainer/Profile
@onready var project_button: Button = $VBoxContainer/PanelContainer/HBoxContainer/Project
@onready var about_button: Button = $VBoxContainer/PanelContainer/HBoxContainer/About
@onready var support_button: Button = $VBoxContainer/PanelContainer/HBoxContainer/Support
@onready var profile_page: ScrollContainer = $VBoxContainer/MarginContainer/ProfilePage
@onready var project_page: ScrollContainer = $VBoxContainer/MarginContainer/ProjectPage
@onready var about_page: ScrollContainer = $VBoxContainer/MarginContainer/AboutPage
@onready var support_page: ScrollContainer = $VBoxContainer/MarginContainer/SupportPage
@onready var http_request: HTTPRequest = $VBoxContainer/MarginContainer/ProfilePage/VBoxContainer/HBoxContainer/VBoxContainer/TextureRect/HTTPRequest
@onready var stats_card: TextureRect = $VBoxContainer/MarginContainer/ProfilePage/VBoxContainer/HBoxContainer/VBoxContainer/StatsCard
@onready var cursor: Sprite2D = $Cursor

var cursor_pos: Vector2 = Vector2.ZERO

#func _ready():
	#http_request.request_completed.connect(_on_http_request_request_completed)
	#var error := http_request.request("https://github-stats-card-generator.vercel.app/api/svg?username=sumoondev&theme=dracula&chart=bars")
	#if error != OK:
		#push_error("An error occurred in the HTTP request.")

func update_cursor():
	cursor.position = cursor_pos

func _on_profile_pressed() -> void:
	profile_button.button_pressed = true
	project_button.button_pressed = false
	about_button.button_pressed = false
	support_button.button_pressed = false
	profile_page.visible = true
	project_page.visible = false
	about_page.visible = false
	support_page.visible = false

func _on_project_pressed() -> void:
	project_button.button_pressed = true
	profile_button.button_pressed = false
	about_button.button_pressed = false
	support_button.button_pressed = false
	profile_page.visible = false
	project_page.visible = true
	about_page.visible = false
	support_page.visible = false

func _on_about_pressed() -> void:
	about_button.button_pressed = true
	profile_button.button_pressed = false
	project_button.button_pressed = false
	support_button.button_pressed = false
	profile_page.visible = false
	project_page.visible = false
	about_page.visible = true
	support_page.visible = false

func _on_support_pressed() -> void:
	support_button.button_pressed = true
	profile_button.button_pressed = false
	project_button.button_pressed = false
	about_button.button_pressed = false
	profile_page.visible = false
	project_page.visible = false
	about_page.visible = false
	support_page.visible = true

func _on_close_pressed() -> void:
	exit.emit()

#func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray) -> void:
	#if result != HTTPRequest.RESULT_SUCCESS:
		#push_error("Image couldn't be downloaded. Try a different image.")
	#var image = Image.new()
	#var error = image.load_png_from_buffer(body)
	#if error != OK:
		#push_error("Couldn't load the image.")
	#var texture = ImageTexture.create_from_image(image)
	## Display the image in a TextureRect node.
	#stats_card.texture = texture
