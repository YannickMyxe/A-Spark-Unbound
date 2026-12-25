class_name BasicEnemyIdleState extends State

@onready var enemy: EnemyBase = get_owner() as EnemyBase
# States
@export var chaseState : State

func physics_update(_delta: float) -> void:
	
	if is_instance_valid(enemy.target):
		switchState(chaseState)

func getName() -> String:
	return "BasicEnemy::IdleState"
