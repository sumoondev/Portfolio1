extends Control

@onready var profile_page = $WindowVBoxContainer/PageContainer/ProfilePage
@onready var project_page = $WindowVBoxContainer/PageContainer/ProjectPage
@onready var support_page = $WindowVBoxContainer/PageContainer/SupportPage
@onready var bottom_space = $WindowVBoxContainer/BottomSpace

@onready var profile_button = $WindowVBoxContainer/NavBarPanelContainer/NavBarHBoxContainer/NavButtons/ProfileButton
@onready var project_button = $WindowVBoxContainer/NavBarPanelContainer/NavBarHBoxContainer/NavButtons/ProjectButton
@onready var support_button = $WindowVBoxContainer/NavBarPanelContainer/NavBarHBoxContainer/NavButtons/SupportButton

@onready var tech_stack_panel = $WindowVBoxContainer/PageContainer/ProfilePage/HBoxContainer/RightPanel/ProfileRightPanel/VBoxContainer/TechStack/VBoxContainer/TechStackPanel
@onready var links_panel = $WindowVBoxContainer/PageContainer/ProfilePage/HBoxContainer/RightPanel/ProfileRightPanel/VBoxContainer/Links/VBoxContainer/LinksPanel

@onready var comment_text = $WindowVBoxContainer/PageContainer/ProfilePage/HBoxContainer/LeftPanel/VBoxContainer/PanelContainer2/VBoxContainer/PanelContainer/HBoxContainer/CommentText

@onready var game_cards = get_tree().get_nodes_in_group("GameCards")
@onready var non_game_cards = get_tree().get_nodes_in_group("NonGameCards")

@onready var all_button = $WindowVBoxContainer/PageContainer/ProjectPage/VBoxContainer/PanelContainer/HBoxContainer/AllButton
@onready var project_games_button = $WindowVBoxContainer/PageContainer/ProjectPage/VBoxContainer/PanelContainer/HBoxContainer/ProjectGamesButton
@onready var project_non_games_button = $WindowVBoxContainer/PageContainer/ProjectPage/VBoxContainer/PanelContainer/HBoxContainer/ProjectNonGamesButton

var show_list: int

func _ready() -> void:
	show_list = 0

func show_profile_page():
	profile_page.visible = true
	project_page.visible = false
	support_page.visible = false
	bottom_space.visible = true
	
	profile_button.button_pressed = true
	project_button.button_pressed = false
	support_button.button_pressed = false

func show_project_page(list: int = show_list):
	profile_page.visible = false
	project_page.visible = true
	support_page.visible = false
	bottom_space.visible = true
	
	profile_button.button_pressed = false
	project_button.button_pressed = true
	support_button.button_pressed = false
	
	all_button.button_pressed = false
	project_games_button.button_pressed = false
	project_non_games_button.button_pressed = false
	if list == 0:
		all_button.button_pressed = true
		if list == show_list:
			return
		elif show_list == 1:
			show_non_game_cards()
		else:
			show_game_cards()
	elif list == 1:
		project_games_button.button_pressed = true
		if list == show_list:
			return
		elif show_list == 2:
			show_game_cards()
		hide_non_game_cards()
	elif list == 2:
		project_non_games_button.button_pressed = true
		if list == show_list:
			return
		elif show_list == 1:
			show_non_game_cards()
		hide_game_cards()
	show_list = list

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

func _on_tech_stack_button_toggled(toggled_on: bool) -> void:
	tech_stack_panel.visible = toggled_on

func _on_links_button_toggled(toggled_on: bool) -> void:
	links_panel.visible = toggled_on

func _on_link_button_pressed() -> void:
	comment_text.clear()

func _on_games_button_pressed() -> void:
	show_project_page(1)

func _on_projects_button_pressed() -> void:
	show_project_page(0)

func _on_explore_projects_pressed() -> void:
	show_project_page(0)

func show_game_cards():
	for game in game_cards:
		game.visible = true

func show_non_game_cards():
	for non_game in non_game_cards:
		non_game.visible = true

func hide_game_cards():
	for game in game_cards:
		game.visible = false

func hide_non_game_cards():
	for non_game in non_game_cards:
		non_game.visible = false

func _on_all_button_pressed() -> void:
	show_project_page(0)

func _on_project_games_button_pressed() -> void:
	show_project_page(1)

func _on_project_non_games_button_pressed() -> void:
	show_project_page(2)
