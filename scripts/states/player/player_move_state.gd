class_name PlayerMoveState extends State

@onready var inputComponent: InputComponent = %InputComponent
@export var idleState: State
@export var dashState: State
@export var dashAbility: AbilityWithCooldownComponent


func physics_update(_delta: float) -> void:
	
	# When you can switch to a state, don't forget to return immediately
	
	if inputComponent.dash_pressed:
		if dashAbility.canActivate():
			switchState(dashState)
			return
	
	# Keep idle as a low priority state
	if inputComponent.move_dir == Vector2.ZERO:
		switchState(idleState)
		return
	

func getName() -> String:
	return "PlayerMoveState"
