class_name MovementComponent extends Node

@export var body: CharacterBody2D
@export var model: Node2D
@export var speed: float = 255.0
@export var jump_velocity: float = -850.0
@export var gravity_multiplier: float = 1.0
@export var allow_jump := true
@export var allow_movement := true
@export var coyote_time : Timer # Set OneShot to enabled to stop a looping timer

var _coyote_started := false # If the timer has started
var _coyote_jumped := false # if already jumped in coyote time

var direction := Vector2.ZERO
var wants_to_jump := false

var lookDirection = [LookDirectionHorizontal.RIGHT, LookDirectionVertical.NEUTRAL]
signal VerticalLookDirectionChanged(direction: LookDirectionVertical)
signal HorizontalLookDirectionChanged(direction: LookDirectionHorizontal)

var velocity_override_active := false
var velocity_override := Vector2.ZERO

enum LookDirectionVertical {
	NEUTRAL, UP, DOWN
}

enum LookDirectionHorizontal {
	LEFT, RIGHT
}

func tick(delta: float) -> void: 
	if body == null:
		return
	
	if velocity_override_active:
		body.velocity = velocity_override
	else:
		_normal_movement_hanlder(delta)
	
	
	body.move_and_slide()

# Apply un-overriden movement
func _normal_movement_hanlder(delta: float) -> void:
	if allow_movement:
		body.velocity.x = direction.x * speed
		updateLookDirection()
	# showDirection(lookDirection)
	
	var is_on_floor = body.is_on_floor()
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

func updateLookDirection() -> void:
	# Set the looking direction based on the direction vector
	if direction.x > 0:
		_update_horizontal(LookDirectionHorizontal.RIGHT)
	elif direction.x < 0:
		_update_horizontal(LookDirectionHorizontal.LEFT)
	
	# If not looking up or down, you can also look neutral unlike Left/Right
	if direction.y < 0:
		_update_vertical(LookDirectionVertical.UP)
	elif direction.y > 0:
		_update_vertical(LookDirectionVertical.DOWN)
	else:
		_update_vertical(LookDirectionVertical.NEUTRAL)
	
	pass

func showDirection() -> void:
	var H_Dir: String 
	var V_Dir: String = "Neutral"
	var horizontalDirection = lookDirection[0]
	var verticalDirection = lookDirection[1]
	
	if horizontalDirection == LookDirectionHorizontal.LEFT: H_Dir = "Left"
	elif horizontalDirection == LookDirectionHorizontal.RIGHT: H_Dir = "Right"
	
	if verticalDirection == LookDirectionVertical.UP: V_Dir = "Up"
	elif verticalDirection == LookDirectionVertical.DOWN: V_Dir = "Down"
	
	print("Looking: [%s, %s]" % [H_Dir, V_Dir])
	pass

func _update_vertical(dir: LookDirectionVertical) -> void:
	if dir == lookDirection[1]: return
	
	lookDirection[1] = dir
	VerticalLookDirectionChanged.emit(dir)
	pass

func _update_horizontal(dir: LookDirectionHorizontal) -> void:
	if dir == lookDirection[0]: return
	
	lookDirection[0] = dir
	HorizontalLookDirectionChanged.emit(dir)
	pass

func set_velocity_override(new_velocity: Vector2) -> void:
	velocity_override = new_velocity
	velocity_override_active = true

func clear_velocity_override() -> void:
	velocity_override_active = false
