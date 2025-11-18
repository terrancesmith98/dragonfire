extends CharacterBody2D

@export var npc_name: String = "NPC"
@export var dialogue_data: Dictionary = {}
@export var shop_type: String = ""  # "weapons", "potions", "food", "clothing"

@onready var interaction_area: Area2D = $InteractionArea
@onready var shop_ui: Control = null

var player_in_range: bool = false

func _ready():
	if interaction_area:
		interaction_area.body_entered.connect(_on_body_entered)
		interaction_area.body_exited.connect(_on_body_exited)
	
	# Find shop UI in scene
	shop_ui = get_tree().get_first_node_in_group("shop_ui")
	if not shop_ui:
		# Try to find it globally
		shop_ui = get_node_or_null("/root/ShopUI")

func _input(event):
	if event.is_action_pressed("ui_accept") and player_in_range:
		start_interaction()
	elif (event is InputEventKey and event.pressed and event.keycode == KEY_E) and player_in_range:
		start_interaction()

func _on_body_entered(body):
	if body.name == "Player":
		player_in_range = true

func _on_body_exited(body):
	if body.name == "Player":
		player_in_range = false

func start_interaction():
	if shop_type != "":
		# Start with dialogue, then open shop
		var dialogue = {
			"name": npc_name,
			"text": get_shop_greeting(),
			"choices": [
				{
					"text": "Browse shop",
					"action": "open_shop"
				},
				{
					"text": "Goodbye",
					"action": "close"
				}
			]
		}
		if DialogueManager:
			DialogueManager.start_dialogue(self, dialogue)
	else:
		# Regular dialogue
		if DialogueManager:
			DialogueManager.start_dialogue(self, dialogue_data)

func get_shop_greeting() -> String:
	match shop_type:
		"weapons":
			return "Welcome to my weapons shop! What can I get for you?"
		"potions":
			return "Hello! Looking for potions? I have the best selection in town!"
		"food":
			return "Welcome! Hungry? I've got fresh food and drinks!"
		"clothing":
			return "Welcome to my clothing shop! Find something that suits your style!"
		_:
			return "Hello there!"

func open_shop():
	var shop_items = get_shop_items()
	if not shop_ui:
		shop_ui = get_tree().get_first_node_in_group("shop_ui")
	if shop_ui and shop_ui.has_method("open_shop"):
		shop_ui.open_shop(shop_items)

func get_shop_items() -> Array:
	var items = []
	var category = Item.ItemCategory.MISC
	
	match shop_type:
		"weapons":
			category = Item.ItemCategory.WEAPON
		"potions":
			category = Item.ItemCategory.POTION
		"food":
			category = Item.ItemCategory.FOOD
		"clothing":
			category = Item.ItemCategory.CLOTHING
	
	var shop_item_list = ItemDatabase.get_items_by_category(category)
	for item in shop_item_list:
		items.append({"item": item, "price": item.value})
	
	return items

