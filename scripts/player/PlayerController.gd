extends CharacterBody2D

@export var speed: float = 100.0
@export var acceleration: float = 500.0
@export var friction: float = 500.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var input_vector: Vector2 = Vector2.ZERO

func _ready():
	if not sprite:
		# Create a simple sprite if AnimatedSprite2D doesn't exist
		sprite = AnimatedSprite2D.new()
		add_child(sprite)
		sprite.name = "AnimatedSprite2D"
	
	# Connect to stats for energy-based speed
	if Stats:
		Stats.energy_changed.connect(_on_energy_changed)

func _physics_process(delta):
	handle_input()
	apply_movement(delta)
	update_animation()

func handle_input():
	input_vector = Vector2.ZERO
	
	if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):
		input_vector.y -= 1
	if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):
		input_vector.y += 1
	if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):
		input_vector.x -= 1
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
		input_vector.x += 1
	
	input_vector = input_vector.normalized()

func apply_movement(delta):
	var current_speed = speed
	if Stats:
		current_speed *= Stats.get_energy_multiplier()
	
	if input_vector != Vector2.ZERO:
		velocity = velocity.move_toward(input_vector * current_speed, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	
	move_and_slide()

func update_animation():
	if not sprite:
		return
	
	# Simple animation based on movement
	if input_vector.length() > 0:
		if abs(input_vector.x) > abs(input_vector.y):
			if input_vector.x > 0:
				sprite.flip_h = false
			else:
				sprite.flip_h = true
		# In a real implementation, you'd set animation to "walk"
	else:
		# In a real implementation, you'd set animation to "idle"
		pass

func _on_energy_changed(_new_value: int, _max_value: int):
	# Speed is already updated via get_energy_multiplier in apply_movement
	pass

