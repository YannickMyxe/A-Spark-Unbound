class_name KnockbackComponent extends Node

@export var decay_rate: float = 1200.0
@export var movement_component: MovementComponent

var knockback_velocity: Vector2 = Vector2.ZERO

var is_active: bool:
	get:
		return knockback_velocity.length_squared() > 1.0

func _ready() -> void:
	if movement_component == null:
		push_error("Knockback-Component cannot work without a movement component")
		return
	
	pass


func apply_knockback(
		direction: Vector2,
		force: float
) -> void:
	if direction.is_zero_approx() or force <= 0.0: return
	
	knockback_velocity = direction.normalized() * force
	pass

func update_knockback(delta: float) -> void:
	knockback_velocity = knockback_velocity.move_toward(
			Vector2.ZERO,
			decay_rate * delta
	)
	movement_component.update_knockback(knockback_velocity)
	pass
