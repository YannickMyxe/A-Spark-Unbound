class_name BasicEnemyChaseState extends State

@onready var enemy: EnemyBase = get_owner() as EnemyBase
@export var vertical_tolerance: float = 48.0
# States
@export var idleState : State
@export var attack_state: State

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
	
	var horizontal_distance: float = absf(target_offset.x)
	var vertical_distance: float = absf(target_offset.y)

	# Face the enemy at their target
	enemy.facing.look_horizontal(target_offset.x)
	
	# Check whether the player is too far away.
	if enemy.get_distance_to_target() > enemy.disengage_range:
		enemy.target = null
		enemy.velocity.x = 0.0
		switchState(idleState)
		return
	
	# Player is within melee range.
	if horizontal_distance <= enemy.attack_range and vertical_distance <= vertical_tolerance:
		enemy.velocity.x = 0.0
		print("Going to attack!")
		# switchState(attack_state)
		return

	# Otherwise, move towards the player.
	enemy.velocity.x = (
		signf(target_offset.x) * enemy.movement_speed
	)

func getName() -> String:
	return "BasicEnemy::ChaseState"
