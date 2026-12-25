class_name DashAbilityComponent extends AbilityWithCooldownComponent

@export var allow_dash := true
@export var dash_speed: float = 500.0
@export var dash_speed_multiplier: float = 4.5  # To amplify the speed without having to write a massive speed number
@export var dash_duration: float = 0.2
@export var movement_component: MovementComponent
@export var facing: FacingComponent

signal dash_finished

var dash_timer: float = 0.0
var is_dashing: bool = false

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

	movement_component.set_velocity_override(dashVelocity)

func end_dash() -> void:
	is_dashing = false
	movement_component.clear_velocity_override()
	dash_finished.emit()

func update_dash(delta: float) -> void:
	if not is_dashing:
		return  # Do not process when not dashing

	dash_timer -= delta  # update the timer with the delta

	# Check if we need to end the dash
	if dash_timer <= 0.0:
		end_dash()
