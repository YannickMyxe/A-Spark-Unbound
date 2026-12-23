class_name PlayerDashState extends State

@onready var inputComponent: InputComponent = %InputComponent
@onready var movementComponent: MovementComponent = %MovementComponent
@export var idleState: State
@export var moveState: State
@export var dashAbility : DashAbilityComponent

func _ready() -> void:
	dashAbility.dash_finished.connect(stop)

func enterState() -> void:
	dashAbility.activate()
	movementComponent.allow_movement = false
	
	var dash_direction = inputComponent.move_dir
	
	# Check if the the player is basically standing still
	if dash_direction.is_zero_approx():
		# If so, move the player into its looking direction
		if movementComponent.lookDirection[0] == MovementComponent.LookDirectionHorizontal.LEFT:
			dash_direction = Vector2.LEFT
		else:
			dash_direction = Vector2.RIGHT
	
	dashAbility.start_dash(dash_direction)

func physics_update(_delta: float) -> void:
	dashAbility.update_dash(_delta)
	pass
	
func stop() -> void:
	movementComponent.allow_movement = true
	if inputComponent.move_dir == Vector2.ZERO:
		switchState(idleState)
	else:
		switchState(moveState)
	pass

func getName() -> String:
	return "PlayerDashState"
