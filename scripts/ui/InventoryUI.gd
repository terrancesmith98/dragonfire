extends Control

@onready var grid_container: GridContainer = $Panel/ScrollContainer/GridContainer
@onready var item_slot_scene = preload("res://scenes/ui/ItemSlot.tscn")

var inventory: Node = null
var slots: Array = []

func _ready():
	# Find inventory system
	inventory = Inventory
	if inventory:
		inventory.inventory_changed.connect(_on_inventory_changed)
		update_inventory_display()
	add_to_group("inventory_ui")

func _input(event):
	# Toggle inventory with I key or ESC
	if event.is_action_pressed("ui_cancel") or (event is InputEventKey and event.pressed and event.keycode == KEY_I):
		visible = not visible
		get_viewport().set_input_as_handled()

func update_inventory_display():
	# Clear existing slots
	for child in grid_container.get_children():
		child.queue_free()
	slots.clear()
	
	if not inventory:
		return
	
	# Create slots for inventory
	for i in range(inventory.max_slots):
		var slot = item_slot_scene.instantiate()
		slot.slot_index = i
		slot.inventory_ui = self
		grid_container.add_child(slot)
		slots.append(slot)
	
	refresh_slots()

func refresh_slots():
	if not inventory:
		return
	
	for i in range(min(slots.size(), inventory.slots.size())):
		var slot = slots[i]
		var inv_slot = inventory.get_slot(i)
		if inv_slot and not inv_slot.is_empty():
			slot.set_item(inv_slot.item, inv_slot.quantity)
		else:
			slot.clear_item()

func _on_inventory_changed():
	refresh_slots()

func on_slot_clicked(slot_index: int):
	if inventory:
		inventory.use_item(slot_index)

