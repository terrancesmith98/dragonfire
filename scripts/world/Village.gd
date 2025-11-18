extends Node2D

@onready var player_spawn: Marker2D = $PlayerSpawn
@onready var player: CharacterBody2D = null

func _ready():
	spawn_player()
	setup_ui()

func spawn_player():
	if player_spawn:
		var player_scene = load("res://scenes/player/Player.tscn")
		if player_scene:
			player = player_scene.instantiate()
			player.position = player_spawn.position
			add_child(player)

func setup_ui():
	# Add HUD
	var hud_scene = load("res://scenes/ui/HUD.tscn")
	if hud_scene:
		var hud = hud_scene.instantiate()
		add_child(hud)
	
	# Add Dialogue UI
	var dialogue_scene = load("res://scenes/ui/DialogueUI.tscn")
	if dialogue_scene:
		var dialogue_ui = dialogue_scene.instantiate()
		add_child(dialogue_ui)
	
	# Add Shop UI
	var shop_scene = load("res://scenes/ui/ShopUI.tscn")
	if shop_scene:
		var shop_ui = shop_scene.instantiate()
		shop_ui.add_to_group("shop_ui")
		add_child(shop_ui)
	
	# Add Inventory UI (hidden by default, toggle with ESC key)
	var inventory_scene = load("res://scenes/ui/InventoryUI.tscn")
	if inventory_scene:
		var inventory_ui = inventory_scene.instantiate()
		inventory_ui.visible = false
		add_child(inventory_ui)
	
	# Add Combat UI
	var combat_scene = load("res://scenes/ui/CombatUI.tscn")
	if combat_scene:
		var combat_ui = combat_scene.instantiate()
		add_child(combat_ui)

func toggle_inventory():
	var inventory_ui = get_tree().get_first_node_in_group("inventory_ui")
	if not inventory_ui:
		inventory_ui = get_node_or_null("InventoryUI")
	if inventory_ui:
		inventory_ui.visible = not inventory_ui.visible

