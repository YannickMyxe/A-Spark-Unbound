class_name PlayerDashState extends State

@onready var inputComponent: InputComponent = %InputComponent
@onready var movementComponent: MovementComponent = %MovementComponent
@export var idleState: State
@export var moveState: State
@export var dashAbility : DashAbilityComponent

func _ready() -> void:
	dashAbility.cooldownEnded.connect(stop)

func enterState() -> void:
	dashAbility.activate()
	movementComponent.allow_movement = false
	dashAbility.direction = inputComponent.move_dir
	dashAbility.start_dash()

func update(_delta: float) -> void:
	dashAbility.tick(_delta)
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
