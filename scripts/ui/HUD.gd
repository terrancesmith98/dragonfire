extends Control

@onready var health_bar: Control = $VBoxContainer/HealthBar
@onready var energy_bar: Control = $VBoxContainer/EnergyBar
@onready var thirst_bar: Control = $VBoxContainer/ThirstBar
@onready var hunger_bar: Control = $VBoxContainer/HungerBar

func _ready():
	if Stats:
		Stats.health_changed.connect(_on_health_changed)
		Stats.energy_changed.connect(_on_energy_changed)
		Stats.thirst_changed.connect(_on_thirst_changed)
		Stats.hunger_changed.connect(_on_hunger_changed)
		
		# Initialize bars
		_on_health_changed(Stats.current_health, Stats.max_health)
		_on_energy_changed(Stats.current_energy, Stats.max_energy)
		_on_thirst_changed(Stats.current_thirst, Stats.max_thirst)
		_on_hunger_changed(Stats.current_hunger, Stats.max_hunger)

func _on_health_changed(new_value: int, max_value: int):
	if health_bar and health_bar.has_method("set_stat"):
		health_bar.set_stat(new_value, max_value)

func _on_energy_changed(new_value: int, max_value: int):
	if energy_bar and energy_bar.has_method("set_stat"):
		energy_bar.set_stat(new_value, max_value)

func _on_thirst_changed(new_value: int, max_value: int):
	if thirst_bar and thirst_bar.has_method("set_stat"):
		thirst_bar.set_stat(new_value, max_value)

func _on_hunger_changed(new_value: int, max_value: int):
	if hunger_bar and hunger_bar.has_method("set_stat"):
		hunger_bar.set_stat(new_value, max_value)

