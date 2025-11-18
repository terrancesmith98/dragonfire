extends Control

@onready var dialogue_label: Label = $Panel/VBoxContainer/DialogueLabel
@onready var name_label: Label = $Panel/VBoxContainer/NameLabel
@onready var choices_container: VBoxContainer = $Panel/VBoxContainer/ChoicesContainer
@onready var continue_button: Button = $Panel/VBoxContainer/ContinueButton

var choice_buttons: Array[Button] = []

func _ready():
	visible = false
	if DialogueManager:
		DialogueManager.dialogue_started.connect(_on_dialogue_started)
		DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	if continue_button:
		continue_button.pressed.connect(_on_continue_pressed)

func _on_dialogue_started(_npc_name: String):
	visible = true
	update_dialogue_display()

func _on_dialogue_ended():
	visible = false
	clear_choices()

func update_dialogue_display():
	if not DialogueManager:
		return
	
	var text = DialogueManager.get_current_text()
	var choices = DialogueManager.get_current_choices()
	
	if name_label:
		name_label.text = DialogueManager.current_dialogue.get("name", "NPC")
	
	if dialogue_label:
		dialogue_label.text = text
	
	clear_choices()
	
	if choices.size() > 0:
		create_choice_buttons(choices)
		if continue_button:
			continue_button.visible = false
	else:
		if continue_button:
			continue_button.visible = true

func create_choice_buttons(choices: Array):
	for i in range(choices.size()):
		var choice = choices[i]
		var button = Button.new()
		button.text = choice.get("text", "Choice " + str(i))
		button.pressed.connect(func(): _on_choice_selected(i))
		choices_container.add_child(button)
		choice_buttons.append(button)

func clear_choices():
	for button in choice_buttons:
		button.queue_free()
	choice_buttons.clear()

func _on_choice_selected(index: int):
	if DialogueManager:
		DialogueManager.select_choice(index)
		update_dialogue_display()

func _on_continue_pressed():
	if DialogueManager:
		DialogueManager.end_dialogue()

