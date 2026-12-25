class_name BasicEnemyIdleState extends State

@export var chaseState : State
@export var enemy: EnemyBase

func physics_update(_delta: float) -> void:

	if is_instance_valid(enemy.target):
		switchState(chaseState)

func getName() -> String:
	return "BasicEnemy::IdleState"
