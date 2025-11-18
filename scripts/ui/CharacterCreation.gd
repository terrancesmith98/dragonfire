extends Control

@onready var name_input: LineEdit = $Panel/VBoxContainer/NameContainer/NameInput
@onready var race_option: OptionButton = $Panel/VBoxContainer/RaceContainer/RaceOption
@onready var hair_color_picker: ColorPickerButton = $Panel/VBoxContainer/AppearanceContainer/HairColorPicker
@onready var skin_color_picker: ColorPickerButton = $Panel/VBoxContainer/AppearanceContainer/SkinColorPicker
@onready var clothing_color_picker: ColorPickerButton = $Panel/VBoxContainer/AppearanceContainer/ClothingColorPicker
@onready var create_button: Button = $Panel/VBoxContainer/CreateButton
@onready var preview_label: Label = $Panel/VBoxContainer/PreviewContainer/PreviewLabel

var character_data: CharacterData

func _ready():
	character_data = CharacterData.new()
	
	# Populate race options
	race_option.add_item("Human")
	race_option.add_item("Dwarf")
	race_option.add_item("Elf")
	race_option.add_item("Half-Orc")
	
	# Set default colors
	hair_color_picker.color = Color.WHITE
	skin_color_picker.color = Color(0.8, 0.6, 0.4)
	clothing_color_picker.color = Color.BLUE
	
	# Connect signals
	create_button.pressed.connect(_on_create_pressed)
	name_input.text_changed.connect(_on_name_changed)
	race_option.item_selected.connect(_on_race_selected)
	hair_color_picker.color_changed.connect(_on_hair_color_changed)
	skin_color_picker.color_changed.connect(_on_skin_color_changed)
	clothing_color_picker.color_changed.connect(_on_clothing_color_changed)
	
	update_preview()

func _on_name_changed(new_text: String):
	character_data.character_name = new_text
	update_preview()

func _on_race_selected(index: int):
	character_data.race = index as CharacterData.Race
	update_preview()

func _on_hair_color_changed(color: Color):
	character_data.hair_color = color
	update_preview()

func _on_skin_color_changed(color: Color):
	character_data.skin_color = color
	update_preview()

func _on_clothing_color_changed(color: Color):
	character_data.clothing_color = color
	update_preview()

func update_preview():
	var race_name = character_data.get_race_name()
	var name_text: String
	if character_data.character_name != "":
		name_text = character_data.character_name
	else:
		name_text = "Adventurer"
	preview_label.text = "Name: %s\nRace: %s" % [name_text, race_name]

func _on_create_pressed():
	if character_data.character_name == "":
		character_data.character_name = "Adventurer"
	
	# Initialize stats from character data
	if Stats:
		Stats.initialize_from_character_data(character_data)
	
	# Initialize starting inventory
	if Inventory:
		Inventory.initialize_starting_inventory()
	
	# Start the game
	if GameManager:
		GameManager.current_player_data = character_data
		GameManager.start_new_game(character_data)

