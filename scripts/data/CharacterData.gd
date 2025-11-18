extends Resource
class_name CharacterData

enum Race {
	HUMAN,
	DWARF,
	ELF,
	HALF_ORC
}

@export var character_name: String = "Adventurer"
@export var race: Race = Race.HUMAN
@export var hair_color: Color = Color.WHITE
@export var skin_color: Color = Color(0.8, 0.6, 0.4)
@export var clothing_color: Color = Color.BLUE

# Base stats
@export var base_health: int = 100
@export var base_energy: int = 100
@export var base_strength: int = 10
@export var base_agility: int = 10
@export var base_intelligence: int = 10

func get_race_name() -> String:
	match race:
		Race.HUMAN:
			return "Human"
		Race.DWARF:
			return "Dwarf"
		Race.ELF:
			return "Elf"
		Race.HALF_ORC:
			return "Half-Orc"
		_:
			return "Unknown"

func get_race_bonuses() -> Dictionary:
	match race:
		Race.HUMAN:
			return {"health": 0, "energy": 0, "strength": 0, "agility": 0, "intelligence": 0}
		Race.DWARF:
			return {"health": 20, "energy": -10, "strength": 5, "agility": -5, "intelligence": 0}
		Race.ELF:
			return {"health": -10, "energy": 20, "strength": -5, "agility": 5, "intelligence": 5}
		Race.HALF_ORC:
			return {"health": 30, "energy": -5, "strength": 10, "agility": 0, "intelligence": -5}
		_:
			return {}

