class_name BasicEnemyChaseState extends State

@export var enemy: EnemyBase
@export var attack_state: State
@export var attack_range: float = 65.0

@export var idleState : State

func physics_update(_delta: float) -> void:
	
	if not is_instance_valid(enemy.target):
		switchState(idleState)
		return
	
	# Valid Target found, now starting chase
	
	var distance: float = enemy.get_distance_to_target()
	
	if distance <= attack_range:
		# switch to attack
		print("Going to attack! ~soon")
	
	pass

func getName() -> String:
	return "BasicEnemy::ChaseState"

