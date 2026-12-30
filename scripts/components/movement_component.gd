class_name MovementComponent extends Node

@export var body: CharacterBody2D
@export var model: Node2D
@export var speed: float = 255.0
@export var jump_velocity: float = -850.0
@export var gravity_multiplier: float = 1.0
@export var allow_jump := true
@export var allow_movement := true

var direction := Vector2.ZERO
var wants_to_jump := false

# Coyote Time
var _coyote_started := false  # If the timer has started
var _coyote_jumped := false  # if already jumped in coyote time
@export var coyote_time: Timer  # Set OneShot to enabled to stop a looping timer

# Velocity overrides
var velocity_override_active := false
var velocity_override := Vector2.ZERO

# Knockback
var _knockback_horizontal_velocity := 0.0
var allow_knockback: bool = true

func tick(delta: float) -> void:
	if body == null:
		return

	# Stop doing normal movement when override is activated
	# Current: Stops everything, including gravity, future updates might require to add vert/horizontal override itself
	if velocity_override_active:
		body.velocity = velocity_override
	else:
		_normal_movement_handler(delta)

	body.move_and_slide()

# Apply un-overriden movement
func _normal_movement_handler(delta: float) -> void:
	if allow_movement:
		body.velocity.x = direction.x * speed

	var is_on_floor: bool = body.is_on_floor()
	# Handle Gravity when not touching the floor

	if not is_on_floor:
		body.velocity += body.get_gravity() * delta * gravity_multiplier
		if not _coyote_started:
			start_coyote_jump()
	else:
		stop_coyote_jump()

	# Handle jumping
	if can_jump(is_on_floor):
		body.velocity.y = jump_velocity
		wants_to_jump = false
		_coyote_jumped = true

	# Set horizontal velocity, if not allowed to move set it to Zero
	body.velocity.x = (
		direction.x * speed
		if allow_movement
		else 0.0
	)
	
	if allow_knockback:
		body.velocity.x += _knockback_horizontal_velocity

	pass

# Calculates if the player can jump
func can_jump(is_on_floor: bool) -> bool:
	return allow_jump and wants_to_jump and (is_on_floor or can_coyote_jump())

func can_coyote_jump() -> bool:
	if not _coyote_started: return false
	if _coyote_jumped: return false

	return coyote_time.time_left > 0

func start_coyote_jump() -> void:
	coyote_time.start()
	_coyote_started = true
	pass

func stop_coyote_jump() -> void:
	coyote_time.stop()
	_coyote_started = false
	_coyote_jumped = false
	pass

func set_velocity_override(new_velocity: Vector2) -> void:
	velocity_override = new_velocity
	velocity_override_active = true

func clear_velocity_override() -> void:
	velocity_override_active = false

func update_knockback(horizontal_velocity: float) -> bool:
	if not allow_knockback:
		_knockback_horizontal_velocity = 0.0
		return false

	_knockback_horizontal_velocity = horizontal_velocity
	return true
			
func apply_knockback_impulse(impulse: Vector2) -> bool:
	if body == null or not allow_knockback:
		return false

	# Cancel an active velocity override, such as a dash.
	if velocity_override_active:
		clear_velocity_override()

	# Vertical impulse is applied only once. Let gravity handle vertical impulses
	body.velocity.y += impulse.y

	# Horizontal velocity is maintained separately.
	_knockback_horizontal_velocity = impulse.x

	return true