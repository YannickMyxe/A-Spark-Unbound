class_name BasicEnemyChaseState extends State

@onready var enemy: EnemyBase = get_owner() as EnemyBase
@export var vertical_tolerance: float = 48.0
# States
@export var idleState: State
@export var attack_state: BasicEnemyAttackState

@export_group("Combat Decisions")
@export_range(0.0, 20.0, 0.1)
var chase_weight: float = 4.0

@export_range(0.1, 2.0, 0.05)
var decision_interval_min: float = 0.35

@export_range(0.1, 2.0, 0.05)
var decision_interval_max: float = 0.65

var decision_timer: float = 0.0
var rng := RandomNumberGenerator.new()


func _ready() -> void:
	rng.randomize()

func enterState() -> void:
	_randomize_decision_timer()

func physics_update(delta: float) -> void:

	if not is_instance_valid(enemy.target):
		_reset_and_switch_state(idleState)
		return

	var target_offset: Vector2 = (
			enemy.target.global_position - enemy.global_position
	)

	var horizontal_distance: float = enemy.get_horizontal_distance_to_target()
	var vertical_distance: float = absf(target_offset.y)

	enemy.facing.look_horizontal(target_offset.x)

	# Check disengage range.
	if enemy.get_distance_to_target() > enemy.disengage_range:
		enemy.target = null
		_reset_and_switch_state(idleState)
		return

	# Make combat decisions at intervals.
	decision_timer -= delta

	if decision_timer <= 0.0:
		_randomize_decision_timer()

		if vertical_distance <= vertical_tolerance:
			if attack_state.choose_attack_or_chase(chase_weight):
				_reset_and_switch_state(attack_state)
				return

	# Maintain preferred engagement distance.
	if horizontal_distance <= enemy.get_stop_distance():
		enemy.motor.set_movement_velocity(0.0)
		return

	# Otherwise continue chasing.
	enemy.motor.set_movement_velocity(
			signf(target_offset.x) * enemy.movement_speed
	)
	pass

func _randomize_decision_timer() -> void:
	decision_timer = rng.randf_range(
			decision_interval_min,
			maxf(decision_interval_min, decision_interval_max)
	)
	pass

func _reset_and_switch_state(state: State) -> void:
	enemy.motor.set_movement_velocity(0.0)
	switchState(state)
	pass


func getName() -> String:
	return "BasicEnemy::Chase"
