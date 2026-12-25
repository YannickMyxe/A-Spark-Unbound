class_name BasicEnemyChaseState extends State

@onready var enemy: EnemyBase = get_owner() as EnemyBase
@export var vertical_tolerance: float = 48.0
# States
@export var idleState : State
@export var attack_state: BasicEnemyAttackState

func physics_update(_delta: float) -> void:
	
	if not is_instance_valid(enemy.target):
		# No valid target found, stop moving and go to Idle
		enemy.velocity.x = 0.0
		switchState(idleState)
		return
	
	# Valid Target found, now starting chase
	var target_offset: Vector2 = (
			enemy.target.global_position - enemy.global_position
	)
	
	var horizontal_distance: float = enemy.get_horizontal_distance_to_target()
	var vertical_distance: float = absf(target_offset.y)

	# Face the enemy at their target
	enemy.facing.look_horizontal(target_offset.x)
	
	# Check whether the player is too far away.
	if enemy.get_distance_to_target() > enemy.disengage_range:
		enemy.target = null
		enemy.velocity.x = 0.0
		switchState(idleState)
		return

	# Attack if one is off cooldown and in range
	if vertical_distance <= vertical_tolerance and attack_state.pick_attack():
		enemy.velocity.x = 0.0
		switchState(attack_state)
		return

	# Close enough, but waiting for a cooldown
	if horizontal_distance <= enemy.get_stop_distance():
		enemy.velocity.x = 0.0
		return

	# Otherwise, move towards the player
	enemy.velocity.x = signf(target_offset.x) * enemy.movement_speed

func getName() -> String:
	return "BasicEnemy::Chase"
