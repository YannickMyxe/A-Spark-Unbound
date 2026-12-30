class_name BasicEnemy extends EnemyBase

@onready var stateMachine: BasicEnemyStateMachine = %BasicEnemyStateMachine

func _physics_process(delta: float) -> void:

	# Pause AI while stunned.
	if hit_stun.is_stunned:
		motor.set_movement_velocity(0.0)
	else:
		stateMachine.physics_update(delta)

	# Update knockback.
	knockback.update_knockback(delta)

	# Execute physical movement.
	motor.tick(delta)
	pass

func _on_stun_applied() -> void:
	motor.set_movement_velocity(0.0)

	# Interrupt the current attack.
	hitbox_shape.set_deferred("disabled", true)

	if stateMachine.current_state != stateMachine.idle_state:
		stateMachine.switch_state(stateMachine.idle_state)