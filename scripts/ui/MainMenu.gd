extends Control

@onready var new_game_button: Button = $VBoxContainer/NewGameButton
@onready var load_game_button: Button = $VBoxContainer/LoadGameButton
@onready var quit_button: Button = $VBoxContainer/QuitButton

func _ready():
	if new_game_button:
		new_game_button.pressed.connect(_on_new_game_pressed)
	if load_game_button:
		load_game_button.pressed.connect(_on_load_game_pressed)
	if quit_button:
		quit_button.pressed.connect(_on_quit_pressed)

func _on_new_game_pressed():
	# Go to character creation
	if GameManager:
		GameManager.change_scene("res://scenes/ui/CharacterCreation.tscn")

func _on_load_game_pressed():
	# TODO: Implement load game
	if GameManager:
		GameManager.load_game()

func _on_quit_pressed():
	get_tree().quit()

