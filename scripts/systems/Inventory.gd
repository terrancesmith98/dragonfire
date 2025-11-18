extends Node

signal inventory_changed
signal item_added(item: Item, quantity: int)
signal item_removed(item_id: String, quantity: int)
signal item_used(item: Item)

class InventorySlot:
	var item: Item = null
	var quantity: int = 0
	
	func _init(item_data: Item = null, qty: int = 0):
		item = item_data
		quantity = qty
	
	func is_empty() -> bool:
		return item == null or quantity == 0
	
	func can_add(amount: int) -> bool:
		if is_empty():
			return true
		return quantity + amount <= item.max_stack

var slots: Array[InventorySlot] = []
var max_slots: int = 48  # 8x6 grid

func _ready():
	initialize_inventory()

func initialize_inventory():
	slots.clear()
	for i in range(max_slots):
		slots.append(InventorySlot.new())

func add_item(item_id: String, quantity: int = 1) -> bool:
	var item = ItemDatabase.get_item(item_id)
	if item == null:
		return false
	
	# Try to stack with existing items first
	for slot in slots:
		if not slot.is_empty() and slot.item.id == item_id:
			if slot.can_add(quantity):
				slot.quantity += quantity
				inventory_changed.emit()
				item_added.emit(item, quantity)
				return true
			else:
				var can_add = slot.item.max_stack - slot.quantity
				slot.quantity = slot.item.max_stack
				quantity -= can_add
				item_added.emit(item, can_add)
	
	# Find empty slots for remaining items
	while quantity > 0:
		var empty_slot = find_empty_slot()
		if empty_slot == null:
			return false  # Inventory full
		
		var add_amount = min(quantity, item.max_stack)
		empty_slot.item = item
		empty_slot.quantity = add_amount
		quantity -= add_amount
		item_added.emit(item, add_amount)
	
	inventory_changed.emit()
	return true

func remove_item(item_id: String, quantity: int = 1) -> bool:
	for slot in slots:
		if not slot.is_empty() and slot.item.id == item_id:
			if slot.quantity >= quantity:
				slot.quantity -= quantity
				if slot.quantity == 0:
					slot.item = null
				inventory_changed.emit()
				item_removed.emit(item_id, quantity)
				return true
			else:
				quantity -= slot.quantity
				slot.item = null
				slot.quantity = 0
				item_removed.emit(item_id, slot.quantity)
	
	inventory_changed.emit()
	return quantity == 0

func has_item(item_id: String, quantity: int = 1) -> bool:
	var total = 0
	for slot in slots:
		if not slot.is_empty() and slot.item.id == item_id:
			total += slot.quantity
			if total >= quantity:
				return true
	return false

func get_item_count(item_id: String) -> int:
	var total = 0
	for slot in slots:
		if not slot.is_empty() and slot.item.id == item_id:
			total += slot.quantity
	return total

func use_item(slot_index: int) -> bool:
	if slot_index < 0 or slot_index >= slots.size():
		return false
	
	var slot = slots[slot_index]
	if slot.is_empty() or not slot.item.consumable:
		return false
	
	# Apply item effects
	if slot.item.health_restore > 0:
		Stats.restore_health(slot.item.health_restore)
	if slot.item.energy_restore > 0:
		Stats.restore_energy(slot.item.energy_restore)
	if slot.item.thirst_restore > 0:
		Stats.restore_thirst(slot.item.thirst_restore)
	if slot.item.hunger_restore > 0:
		Stats.restore_hunger(slot.item.hunger_restore)
	
	item_used.emit(slot.item)
	remove_item(slot.item.id, 1)
	return true

func find_empty_slot() -> InventorySlot:
	for slot in slots:
		if slot.is_empty():
			return slot
	return null

func get_slot(index: int) -> InventorySlot:
	if index >= 0 and index < slots.size():
		return slots[index]
	return null

func initialize_starting_inventory():
	# Starting supplies
	add_item("bread", 3)
	add_item("water", 5)
	add_item("apple", 2)
	add_item("wooden_sword", 1)
	add_item("leather_armor", 1)

