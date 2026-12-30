class_name BasicEnemyAttackState extends State

@onready var enemy: EnemyBase = get_owner() as EnemyBase
# States
@export var idleState: State

enum Phase {TELEGRAPH, ACTIVE, RECOVERY}

var current_attack: AttackData
var direction: float
var phase: Phase
var time_left: float = 0.0
var ready_at := {}
var rng := RandomNumberGenerator.new()

func _ready() -> void:
	rng.randomize()

func physics_update(delta: float) -> void:
	if not is_instance_valid(enemy.target):
		# No valid target found, switching to Idle
		switchState(idleState)
		return

	time_left -= delta
	if time_left > 0:
		return

	match phase:
		Phase.TELEGRAPH:
			phase = Phase.ACTIVE
			time_left = current_attack.active

			# Start this specific attack's cooldown.
			ready_at[current_attack] = Time.get_ticks_msec() \
					+ int(current_attack.cooldown * 1000.0)

			enemy.motor.set_movement_velocity(
					direction * current_attack.lunge_speed
			)
			enemy.hitbox_shape.set_deferred("disabled", false)
			enemy.spawn_slash_effect(current_attack.hitbox_offset, current_attack.slash_lifetime)
		Phase.ACTIVE:
			phase = Phase.RECOVERY
			time_left = current_attack.recovery
			enemy.motor.set_movement_velocity(0.0)
			enemy.hitbox_shape.set_deferred("disabled", true)
		Phase.RECOVERY:
			switchState(idleState)

	pass

func choose_attack_or_chase(chase_weight: float) -> bool:
	var distance := enemy.get_horizontal_distance_to_target()

	var options: Array[AttackData] = []
	var weights := PackedFloat32Array()

	# First option is always Chase.
	weights.append(maxf(chase_weight, 0.0))

	for attack in enemy.attacks:
		# Check attack range.
		if distance < attack.min_range or distance > attack.max_range:
			continue

		# Check individual cooldown.
		if Time.get_ticks_msec() < ready_at.get(attack, 0):
			continue

		if attack.weight <= 0.0:
			continue

		options.append(attack)
		weights.append(attack.weight)

	if options.is_empty():
		return false

	# Select between Chase and available attacks.
	var selected_index := rng.rand_weighted(weights)

	# Index 0 represents Chase.
	if selected_index == 0:
		print("[%s] Decided to keep chasing." % enemy.name)
		return false

	# Remaining indices represent attacks.
	current_attack = options[selected_index - 1]

	return true

func enterState() -> void:
	var attack_name := current_attack.resource_path.get_file().get_basename()

	print("[%s] Starting attack: %s | Damage: %.1f" % [
		enemy.name,
		attack_name,
		current_attack.damage
	])

	# Each enemy needs its own shape, or they'd all resize together
	var shape := RectangleShape2D.new()
	shape.size = current_attack.hitbox_size
	enemy.hitbox_shape.shape = shape
	enemy.hitbox_shape.position = current_attack.hitbox_offset
	enemy.hitbox.apply_stats(
			current_attack.damage,
			current_attack.knockback_strength,
			current_attack.hit_stun_duration
	)

	enemy.facing.look_horizontal(enemy.target.global_position.x - enemy.global_position.x)
	direction = enemy.facing.facing_direction_vector().x
	enemy.motor.set_movement_velocity(0.0)
	phase = Phase.TELEGRAPH
	time_left = current_attack.telegraph

func exitState() -> void:
	enemy.motor.set_movement_velocity(0.0)
	enemy.hitbox_shape.set_deferred("disabled", true)

func getName() -> String:
	return "BasicEnemy::Attack"
