extends Node

signal scene_changed(new_scene: String)
signal game_started
signal game_paused
signal game_resumed

var current_player_data: CharacterData
var current_scene_path: String = ""

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

func start_new_game(character_data: CharacterData):
	current_player_data = character_data
	game_started.emit()
	change_scene("res://scenes/world/Village.tscn")

func change_scene(path: String):
	current_scene_path = path
	get_tree().change_scene_to_file(path)
	scene_changed.emit(path)

func pause_game():
	get_tree().paused = true
	game_paused.emit()

func resume_game():
	get_tree().paused = false
	game_resumed.emit()

func save_game():
	# TODO: Implement save system
	pass

func load_game():
	# TODO: Implement load system
	pass

