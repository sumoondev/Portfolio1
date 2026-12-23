extends Control

@onready var profile_page = $WindowVBoxContainer/PageContainer/ProfilePage
@onready var project_page = $WindowVBoxContainer/PageContainer/ProjectPage
@onready var support_page = $WindowVBoxContainer/PageContainer/SupportPage
@onready var bottom_space = $WindowVBoxContainer/BottomSpace

@onready var profile_button = $WindowVBoxContainer/NavBarPanelContainer/NavBarHBoxContainer/NavButtons/ProfileButton
@onready var project_button = $WindowVBoxContainer/NavBarPanelContainer/NavBarHBoxContainer/NavButtons/ProjectButton
@onready var support_button = $WindowVBoxContainer/NavBarPanelContainer/NavBarHBoxContainer/NavButtons/SupportButton

func show_profile_page():
	profile_page.visible = true
	project_page.visible = false
	support_page.visible = false
	bottom_space.visible = true
	
	profile_button.button_pressed = true
	project_button.button_pressed = false
	support_button.button_pressed = false

func show_project_page():
	profile_page.visible = false
	project_page.visible = true
	support_page.visible = false
	bottom_space.visible = true
	
	profile_button.button_pressed = false
	project_button.button_pressed = true
	support_button.button_pressed = false

func show_support_page():
	profile_page.visible = false
	profile_page.visible = false
	support_page.visible = true
	bottom_space.visible = false
	
	profile_button.button_pressed = false
	project_button.button_pressed = false
	support_button.button_pressed = true

func _on_profile_button_pressed() -> void:
	show_profile_page()


func _on_project_button_pressed() -> void:
	show_project_page()


func _on_support_button_pressed() -> void:
	show_support_page()
