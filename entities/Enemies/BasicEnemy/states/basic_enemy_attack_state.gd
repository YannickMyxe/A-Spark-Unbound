class_name BasicEnemyAttackState extends State

@onready var enemy: EnemyBase = get_owner() as EnemyBase
# States
@export var idleState : State

func _physics_process(delta: float) -> void:
	if not is_instance_valid(enemy.target):
		# No valid target found, switching to Idle
		switchState(idleState)
		return
	
	pass