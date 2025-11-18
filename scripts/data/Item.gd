extends Resource
class_name Item

enum ItemCategory {
	WEAPON,
	ARMOR,
	POTION,
	FOOD,
	DRINK,
	CLOTHING,
	MISC,
	TOOL
}

enum ItemRarity {
	COMMON,
	UNCOMMON,
	RARE,
	EPIC,
	LEGENDARY
}

@export var id: String = ""
@export var name: String = ""
@export var description: String = ""
@export var category: ItemCategory = ItemCategory.MISC
@export var rarity: ItemRarity = ItemRarity.COMMON
@export var icon: Texture2D
@export var max_stack: int = 1
@export var value: int = 0  # Base value for buying/selling
@export var consumable: bool = false

# Item effects (for consumables)
@export var health_restore: int = 0
@export var energy_restore: int = 0
@export var thirst_restore: int = 0
@export var hunger_restore: int = 0

# Equipment stats (for weapons/armor)
@export var attack_bonus: int = 0
@export var defense_bonus: int = 0
@export var energy_bonus: int = 0
@export var health_bonus: int = 0

func _init():
	pass

