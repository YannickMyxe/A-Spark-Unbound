class_name DashAbilityComponent extends AbilityWithCooldownComponent

@export var allow_dash := true
@export var dash_speed: float = 255.0
@export var dash_duration: float = 0.2
@export var movement_component : MovementComponent

var dash_timer: float = 0.0
var is_dashing: bool = false

func start_dash(direction: Vector2) -> void:
	if is_dashing:
		return # Do not start a new dash while a dash is already active
	
	print("Dash started")
	
	is_dashing = true
	dash_timer = dash_duration

	# Clamp the y velocity for a horizontal dash
	direction.y = 0.0 
	
	var dashVelocity := (
		direction.normalized() * dash_speed
	)
	
	movement_component.set_velocity_override(dashVelocity)

func end_dash() -> void:
	is_dashing = false
	movement_component.clear_velocity_override()

func update_dash(delta: float) -> void:
	if not is_dashing:
		return # Do not process when not dashing

	dash_timer -= delta # update the timer with the delta
	
	# Check if we need to end the dash
	if dash_timer <= 0.0:
		end_dash()
