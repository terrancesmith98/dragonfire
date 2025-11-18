extends Node

var items: Dictionary = {}

func _ready():
	initialize_items()

func initialize_items():
	# Basic Food Items
	create_item("bread", "Bread", "A simple loaf of bread that restores hunger.", Item.ItemCategory.FOOD, 10, 5, 1, true, 0, 0, 0, 20)
	create_item("apple", "Apple", "A fresh apple that restores hunger.", Item.ItemCategory.FOOD, 5, 3, 1, true, 0, 0, 0, 15)
	create_item("meat", "Cooked Meat", "Cooked meat that restores hunger.", Item.ItemCategory.FOOD, 15, 8, 1, true, 0, 0, 0, 30)
	
	# Drinks
	create_item("water", "Water", "Clean water that restores thirst.", Item.ItemCategory.DRINK, 2, 1, 10, true, 0, 0, 30, 0)
	create_item("ale", "Ale", "A mug of ale that restores thirst.", Item.ItemCategory.DRINK, 5, 3, 1, true, 0, 0, 25, 0)
	
	# Potions
	create_item("health_potion", "Health Potion", "Restores health.", Item.ItemCategory.POTION, 25, 15, 1, true, 50, 0, 0, 0)
	create_item("energy_potion", "Energy Potion", "Restores energy.", Item.ItemCategory.POTION, 20, 12, 1, true, 0, 50, 0, 0)
	
	# Weapons
	create_item("wooden_sword", "Wooden Sword", "A basic wooden sword.", Item.ItemCategory.WEAPON, 10, 5, 1, false, 0, 0, 0, 0, 5)
	create_item("iron_sword", "Iron Sword", "A sturdy iron sword.", Item.ItemCategory.WEAPON, 50, 25, 1, false, 0, 0, 0, 0, 15)
	create_item("steel_sword", "Steel Sword", "A well-crafted steel sword.", Item.ItemCategory.WEAPON, 150, 75, 1, false, 0, 0, 0, 0, 25)
	
	# Armor
	create_item("leather_armor", "Leather Armor", "Basic leather protection.", Item.ItemCategory.ARMOR, 30, 15, 1, false, 0, 0, 0, 0, 0, 5)
	create_item("iron_armor", "Iron Armor", "Sturdy iron protection.", Item.ItemCategory.ARMOR, 100, 50, 1, false, 0, 0, 0, 0, 0, 15)
	
	# Clothing
	create_item("basic_shirt", "Basic Shirt", "A simple shirt.", Item.ItemCategory.CLOTHING, 5, 2)
	create_item("traveler_cloak", "Traveler's Cloak", "A practical cloak for travelers.", Item.ItemCategory.CLOTHING, 15, 8)
	
	# Tools
	create_item("pickaxe", "Pickaxe", "A basic mining tool.", Item.ItemCategory.TOOL, 20, 10)
	create_item("axe", "Axe", "A basic chopping tool.", Item.ItemCategory.TOOL, 20, 10)

func create_item(id: String, item_name: String, description: String, category: Item.ItemCategory, value: int, _sell_value: int = 0, 
		max_stack: int = 1, consumable: bool = true, health_restore: int = 0, energy_restore: int = 0, 
		thirst_restore: int = 0, hunger_restore: int = 0, attack_bonus: int = 0, defense_bonus: int = 0):
	var item = Item.new()
	item.id = id
	item.name = item_name
	item.description = description
	item.category = category
	item.value = value
	item.max_stack = max_stack
	item.consumable = consumable
	item.health_restore = health_restore
	item.energy_restore = energy_restore
	item.thirst_restore = thirst_restore
	item.hunger_restore = hunger_restore
	item.attack_bonus = attack_bonus
	item.defense_bonus = defense_bonus
	
	# Create placeholder icon (will be replaced with actual sprites later)
	var image = Image.create(16, 16, false, Image.FORMAT_RGBA8)
	image.fill(Color(0.5, 0.5, 0.5, 1.0))
	var texture = ImageTexture.create_from_image(image)
	item.icon = texture
	
	items[id] = item

func get_item(id: String) -> Item:
	return items.get(id, null)

func get_items_by_category(category: Item.ItemCategory) -> Array:
	var result = []
	for item in items.values():
		if item.category == category:
			result.append(item)
	return result
