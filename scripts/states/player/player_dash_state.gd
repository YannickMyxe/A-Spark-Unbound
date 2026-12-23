class_name PlayerDashState extends State

@onready var inputComponent: InputComponent = %InputComponent
@onready var movementComponent: MovementComponent = %MovementComponent
@export var idleState: State
@export var moveState: State
@export var dashAbility : DashAbilityComponent

func _ready() -> void:
	dashAbility.cooldownEnded.connect(stop)

func enterState() -> void:
	print("Entering dash state")
	dashAbility.activate()
	movementComponent.allow_movement = false
	dashAbility.start_dash(inputComponent.move_dir)

func update(_delta: float) -> void:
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
