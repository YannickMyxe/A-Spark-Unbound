class_name BasicEnemy extends EnemyBase

@onready var stateMachine: BasicEnemyStateMachine = %BasicEnemyStateMachine

func _physics_process(delta: float) -> void:
	
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Update state machine
	stateMachine.physics_update(delta)
	
	# Apply movement
	move_and_slide()
	
