class_name PlayerDashState extends State

@onready var inputComponent: InputComponent = %InputComponent
@onready var movementComponent: PlayerMovementComponent = %PlayerMovementComponent
@export var idleState: State
@export var moveState: State
@export var dashAbility: DashAbilityComponent

func _ready() -> void:
	dashAbility.dash_finished.connect(stop)

func enterState() -> void:
	dashAbility.activate()
	movementComponent.allow_movement = false
	dashAbility.start_dash(inputComponent.move_dir)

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
