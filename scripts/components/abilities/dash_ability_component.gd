class_name DashAbilityComponent extends AbilityWithCooldownComponent

@export var allow_dash := true
@export var dash_speed: float = 500.0
@export var dash_speed_multiplier: float = 4.5  # To amplify the speed without having to write a massive speed number
@export var dash_duration: float = 0.2
@export var motor: CharacterMotorComponent
@export var facing: FacingComponent

signal dash_finished

var dash_timer: float = 0.0
var is_dashing: bool = false

func _ready() -> void:
	super._ready()

	if not is_instance_valid(motor):
		push_error("DashAbilityComponent requires a motor!")
		return
	
	motor.velocity_override_interrupted.connect(
			_on_motor_override_interrupted
	)
	pass
		

func start_dash(direction: Vector2) -> void:
	if is_dashing:
		return  # Do not start a new dash while a dash is already active

	# Discard vertical input
	direction.y = 0.0

	# Set to the facing direction if no horizontal velocity is detected
	if is_zero_approx(direction.x):
		direction = facing.facing_direction_vector()

	is_dashing = true
	dash_timer = dash_duration

	var dashVelocity := (
			direction.normalized() * dash_speed * dash_speed_multiplier
	)

	motor.set_velocity_override(dashVelocity)

func end_dash() -> void:
	if not is_dashing: return
	
	is_dashing = false
	motor.clear_velocity_override()
	dash_finished.emit()
	pass

func update_dash(delta: float) -> void:
	if not is_dashing:
		return  # Do not process when not dashing

	dash_timer -= delta  # update the timer with the delta

	# Check if we need to end the dash
	if dash_timer <= 0.0:
		end_dash()
	pass

func _on_motor_override_interrupted() -> void:
	if not is_dashing: return

	is_dashing = false
	dash_timer = 0.0
	dash_finished.emit()
	pass

