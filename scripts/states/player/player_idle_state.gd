class_name PlayerIdleState extends State

@onready var inputComponent: InputComponent = %InputComponent
@export var moveState: State
@export var dashState: State
@export var dashAbility: AbilityWithCooldownComponent

func physics_update(_delta: float) -> void:
	# Keep Dash a higher priority than move
	if inputComponent.dash_pressed:
		if dashAbility.canActivate():
			SwitchState.emit(dashState)
			return
	
	if inputComponent.move_dir != Vector2.ZERO:
		SwitchState.emit(moveState)
		return
	
	

func getName() -> String:
	return "PlayerIdleState"
