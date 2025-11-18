extends Node

signal dialogue_started(npc_name: String)
signal dialogue_ended
signal dialogue_choice_selected(choice_index: int)

var current_dialogue: Dictionary = {}
var current_npc: Node = null
var dialogue_active: bool = false

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

func start_dialogue(npc: Node, dialogue_data: Dictionary):
	current_npc = npc
	current_dialogue = dialogue_data
	dialogue_active = true
	dialogue_started.emit(dialogue_data.get("name", "Unknown"))

func end_dialogue():
	dialogue_active = false
	current_dialogue = {}
	current_npc = null
	dialogue_ended.emit()

func get_current_text() -> String:
	return current_dialogue.get("text", "")

func get_current_choices() -> Array:
	return current_dialogue.get("choices", [])

func select_choice(index: int):
	var choices = get_current_choices()
	if index >= 0 and index < choices.size():
		var choice = choices[index]
		if choice.has("action"):
			execute_action(choice.action)
		if choice.has("next_dialogue"):
			current_dialogue = choice.next_dialogue
		else:
			end_dialogue()
		dialogue_choice_selected.emit(index)

func execute_action(action: String):
	match action:
		"open_shop":
			if current_npc and current_npc.has_method("open_shop"):
				current_npc.open_shop()
			end_dialogue()
		"close":
			end_dialogue()
		_:
			print("Unknown dialogue action: ", action)

func is_dialogue_active() -> bool:
	return dialogue_active

