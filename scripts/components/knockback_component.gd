class_name KnockbackComponent extends Node

@export_range(0.1, 10000.0, 0.1) # Min, Max, Step
var decay_rate: float = 1200.0
@export var movement_component: MovementComponent

var horizontal_velocity: float = 0.0

var is_active: bool:
	get:
		return not is_zero_approx(horizontal_velocity)

func _ready() -> void:
	if not is_instance_valid(movement_component):
		push_error("Knockback-Component requires a MovementComponent!")
		return
	
	pass


func apply_knockback(
		direction: Vector2,
		strength: float
) -> void:
	if not is_instance_valid(movement_component):
		return

	if direction.is_zero_approx() or strength <= 0.0:
		return
	
	var impulse := direction.normalized() * strength

	if movement_component.apply_knockback_impulse(impulse):
		horizontal_velocity = impulse.x
	pass

func update_knockback(delta: float) -> void:
	if not is_instance_valid(movement_component):
		return

	horizontal_velocity = move_toward(
			horizontal_velocity,
			0.0,
			decay_rate * delta
	)

	if is_zero_approx(horizontal_velocity):
		horizontal_velocity = 0.0

	movement_component.update_knockback(horizontal_velocity)
	pass
