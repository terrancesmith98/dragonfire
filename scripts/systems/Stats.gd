extends Node

signal health_changed(new_value: int, max_value: int)
signal energy_changed(new_value: int, max_value: int)
signal thirst_changed(new_value: int, max_value: int)
signal hunger_changed(new_value: int, max_value: int)
signal stat_depleted(stat_name: String)

var max_health: int = 100
var current_health: int = 100
var max_energy: int = 100
var current_energy: int = 100
var max_thirst: int = 100
var current_thirst: int = 100
var max_hunger: int = 100
var current_hunger: int = 100

var health_regen_rate: float = 0.1  # per second
var energy_regen_rate: float = 0.2  # per second
var thirst_decay_rate: float = 0.05  # per second
var hunger_decay_rate: float = 0.03  # per second

var _regen_timer: float = 0.0
var _decay_timer: float = 0.0

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(delta):
	_regen_timer += delta
	_decay_timer += delta
	
	# Regenerate health and energy every second
	if _regen_timer >= 1.0:
		regenerate_stats()
		_regen_timer = 0.0
	
	# Decay thirst and hunger every second
	if _decay_timer >= 1.0:
		decay_stats()
		_decay_timer = 0.0

func initialize_from_character_data(character_data: CharacterData):
	var bonuses = character_data.get_race_bonuses()
	max_health = character_data.base_health + bonuses.get("health", 0)
	max_energy = character_data.base_energy + bonuses.get("energy", 0)
	current_health = max_health
	current_energy = max_energy
	current_thirst = max_thirst
	current_hunger = max_hunger
	emit_all_stat_signals()

func regenerate_stats():
	# Health regenerates slowly when above 50% hunger and thirst
	if current_hunger > 50 and current_thirst > 50:
		if current_health < max_health:
			current_health = min(current_health + int(health_regen_rate), max_health)
			health_changed.emit(current_health, max_health)
	
	# Energy regenerates when not depleted
	if current_energy < max_energy:
		current_energy = min(current_energy + int(energy_regen_rate), max_energy)
		energy_changed.emit(current_energy, max_energy)

func decay_stats():
	# Thirst and hunger decrease over time
	if current_thirst > 0:
		current_thirst = max(0, current_thirst - int(thirst_decay_rate))
		thirst_changed.emit(current_thirst, max_thirst)
		if current_thirst == 0:
			stat_depleted.emit("thirst")
			# Low thirst causes health drain
			if current_health > 0:
				current_health = max(0, current_health - 1)
				health_changed.emit(current_health, max_health)
	
	if current_hunger > 0:
		current_hunger = max(0, current_hunger - int(hunger_decay_rate))
		hunger_changed.emit(current_hunger, max_hunger)
		if current_hunger == 0:
			stat_depleted.emit("hunger")
			# Low hunger causes health drain
			if current_health > 0:
				current_health = max(0, current_health - 1)
				health_changed.emit(current_health, max_health)

func restore_health(amount: int):
	current_health = min(current_health + amount, max_health)
	health_changed.emit(current_health, max_health)

func restore_energy(amount: int):
	current_energy = min(current_energy + amount, max_energy)
	energy_changed.emit(current_energy, max_energy)

func restore_thirst(amount: int):
	current_thirst = min(current_thirst + amount, max_thirst)
	thirst_changed.emit(current_thirst, max_thirst)

func restore_hunger(amount: int):
	current_hunger = min(current_hunger + amount, max_hunger)
	hunger_changed.emit(current_hunger, max_hunger)

func consume_energy(amount: int):
	current_energy = max(0, current_energy - amount)
	energy_changed.emit(current_energy, max_energy)

func take_damage(amount: int):
	current_health = max(0, current_health - amount)
	health_changed.emit(current_health, max_health)

func get_energy_multiplier() -> float:
	# Returns movement speed multiplier based on energy
	if current_energy > 75:
		return 1.0
	elif current_energy > 50:
		return 0.9
	elif current_energy > 25:
		return 0.75
	else:
		return 0.5

func emit_all_stat_signals():
	health_changed.emit(current_health, max_health)
	energy_changed.emit(current_energy, max_energy)
	thirst_changed.emit(current_thirst, max_thirst)
	hunger_changed.emit(current_hunger, max_hunger)

