extends Node

signal combat_started
signal combat_ended
signal damage_dealt(attacker: String, target: String, damage: int)
signal enemy_defeated(enemy_name: String)

var in_combat: bool = false
var current_enemy: Node = null

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

func start_combat(enemy: Node):
	in_combat = true
	current_enemy = enemy
	combat_started.emit()

func end_combat():
	in_combat = false
	current_enemy = null
	combat_ended.emit()

func calculate_damage(attacker_stats: Dictionary, defender_stats: Dictionary, weapon_attack: int = 0) -> int:
	var base_attack = attacker_stats.get("strength", 10) + weapon_attack
	var defense = defender_stats.get("defense", 5)
	
	var damage = max(1, base_attack - defense)
	# Add some randomness
	damage += randi_range(-2, 2)
	return max(1, damage)

func player_attack_enemy(enemy: Node) -> int:
	if not enemy or not enemy.has_method("get_stats"):
		return 0
	
	var player_stats = {
		"strength": 10,  # Base strength, should come from character data
		"defense": 5
	}
	
	# Get equipped weapon attack bonus
	var weapon_attack = 0
	# TODO: Get from equipped items
	
	var enemy_stats = enemy.get_stats()
	var damage = calculate_damage(player_stats, enemy_stats, weapon_attack)
	
	if enemy.has_method("take_damage"):
		enemy.take_damage(damage)
	
	damage_dealt.emit("Player", enemy.name, damage)
	
	if enemy.has_method("is_defeated") and enemy.is_defeated():
		enemy_defeated.emit(enemy.name)
		end_combat()
	
	return damage

func enemy_attack_player(enemy: Node) -> int:
	if not Stats:
		return 0
	
	var enemy_stats: Dictionary
	if enemy.has_method("get_stats"):
		enemy_stats = enemy.get_stats()
	else:
		enemy_stats = {"strength": 5}
	
	var player_stats = {
		"strength": 10,
		"defense": 5  # TODO: Get from equipped armor
	}
	
	var damage = calculate_damage(enemy_stats, player_stats)
	Stats.take_damage(damage)
	
	damage_dealt.emit(enemy.name, "Player", damage)
	
	if Stats.current_health <= 0:
		# Player defeated
		end_combat()
	
	return damage

