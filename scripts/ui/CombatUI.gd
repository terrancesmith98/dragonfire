extends Control

@onready var combat_log: RichTextLabel = $Panel/VBoxContainer/CombatLog
@onready var attack_button: Button = $Panel/VBoxContainer/ActionsContainer/AttackButton
@onready var defend_button: Button = $Panel/VBoxContainer/ActionsContainer/DefendButton
@onready var run_button: Button = $Panel/VBoxContainer/ActionsContainer/RunButton
@onready var enemy_health_bar: ProgressBar = $Panel/VBoxContainer/EnemyInfo/EnemyHealthBar
@onready var enemy_name_label: Label = $Panel/VBoxContainer/EnemyInfo/EnemyNameLabel

var current_enemy: Node = null

func _ready():
	visible = false
	if CombatManager:
		CombatManager.combat_started.connect(_on_combat_started)
		CombatManager.combat_ended.connect(_on_combat_ended)
		CombatManager.damage_dealt.connect(_on_damage_dealt)
	
	if attack_button:
		attack_button.pressed.connect(_on_attack_pressed)
	if defend_button:
		defend_button.pressed.connect(_on_defend_pressed)
	if run_button:
		run_button.pressed.connect(_on_run_pressed)

func _on_combat_started():
	visible = true
	current_enemy = CombatManager.current_enemy
	update_enemy_info()

func _on_combat_ended():
	visible = false
	current_enemy = null
	if combat_log:
		combat_log.clear()

func update_enemy_info():
	if not current_enemy:
		return
	
	if enemy_name_label:
		enemy_name_label.text = current_enemy.name
	
	if enemy_health_bar and current_enemy.has_method("get_health"):
		var health_data = current_enemy.get_health()
		enemy_health_bar.max_value = health_data.max
		enemy_health_bar.value = health_data.current

func _on_attack_pressed():
	if CombatManager and current_enemy:
		CombatManager.player_attack_enemy(current_enemy)
		update_enemy_info()
		
		# Enemy counter-attack
		if CombatManager.in_combat:
			await get_tree().create_timer(0.5).timeout
			CombatManager.enemy_attack_player(current_enemy)

func _on_defend_pressed():
	# TODO: Implement defend action (reduce incoming damage)
	if combat_log:
		combat_log.append_text("You defend!\n")

func _on_run_pressed():
	if CombatManager:
		CombatManager.end_combat()

func _on_damage_dealt(attacker: String, target: String, damage: int):
	if combat_log:
		combat_log.append_text("%s attacks %s for %d damage!\n" % [attacker, target, damage])

