class_name CharacterMotorComponent
extends Node

@export var body: CharacterBody2D
@export var gravity_multiplier: float = 1.0

signal velocity_override_interrupted

# Horizontal Movement sources
var movement_velocity_x: float = 0.0
var external_velocity_x: float = 0.0

# Velocity override (e.g. dash)
var velocity_override_active: bool = false
var velocity_override: Vector2 = Vector2.ZERO

func _ready() -> void:
	if not is_instance_valid(body):
		push_error("CharacterMotorComponent requires a CharacterBody2D!")
		return
	pass

func set_movement_velocity(value: float) -> void:
	movement_velocity_x = value


func set_external_velocity(value: float) -> void:
	external_velocity_x = value

func set_vertical_velocity(value: float) -> void:
	if not is_instance_valid(body): return
	
	body.velocity.y = value
	pass

func apply_external_impulse(impulse: Vector2) -> bool:
	if not is_instance_valid(body): return false

	# An external impulse interrupts an active override, such as a dash.
	if velocity_override_active:
		velocity_override_active = false
		velocity_override_interrupted.emit()

	body.velocity.y += impulse.y
	external_velocity_x = impulse.x

	return true

func set_velocity_override(new_velocity: Vector2) -> void:
	velocity_override = new_velocity
	velocity_override_active = true


func clear_velocity_override() -> void:
	velocity_override_active = false


func tick(delta: float) -> void:
	if not is_instance_valid(body):
		return

	if velocity_override_active:
		body.velocity = velocity_override
	else:
		# Gravity
		if not body.is_on_floor():
			body.velocity += (
					body.get_gravity() *
					delta *
					gravity_multiplier
			)

		# Combine movement sources.
		body.velocity.x = (
				movement_velocity_x +
				external_velocity_x
		)

	body.move_and_slide()
	pass