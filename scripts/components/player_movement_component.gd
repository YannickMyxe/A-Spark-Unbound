class_name PlayerMovementComponent 
extends Node

@export var motor: CharacterMotorComponent

@export var speed: float = 255.0
@export var jump_velocity: float = -850.0
@export var allow_jump := true
@export var allow_movement := true

var direction := Vector2.ZERO
var wants_to_jump := false

# Coyote Time
@export var coyote_time: Timer

var _coyote_started := false
var _coyote_jumped := false


func _ready() -> void:
	if not is_instance_valid(motor):
		push_error("PlayerMovementComponent requires a CharacterMotorComponent!")


func tick(_delta: float) -> void:
	if not is_instance_valid(motor):
		return

	if not is_instance_valid(motor.body):
		return

	var is_on_floor := motor.body.is_on_floor()

	# Coyote time
	if not is_on_floor:
		if not _coyote_started:
			start_coyote_jump()
	else:
		stop_coyote_jump()

	# Jumping
	if can_jump(is_on_floor):
		motor.set_vertical_velocity(jump_velocity)
		wants_to_jump = false
		_coyote_jumped = true

	# Calculate desired horizontal movement.
	var horizontal_velocity := (
		direction.x * speed
		if allow_movement
		else 0.0
	)

	motor.set_movement_velocity(horizontal_velocity)


func can_jump(is_on_floor: bool) -> bool:
	return (
			allow_jump
			and wants_to_jump
			and (is_on_floor or can_coyote_jump())
	)


func can_coyote_jump() -> bool:
	if not _coyote_started or _coyote_jumped:
		return false

	if not is_instance_valid(coyote_time):
		return false

	return coyote_time.time_left > 0.0


func start_coyote_jump() -> void:
	if is_instance_valid(coyote_time):
		coyote_time.start()

	_coyote_started = true


func stop_coyote_jump() -> void:
	if is_instance_valid(coyote_time):
		coyote_time.stop()

	_coyote_started = false
	_coyote_jumped = false
