class_name PlayerMoveState extends State

@onready var inputComponent: InputComponent = %InputComponent
@export var idleState: State
@export var dashState: State
@export var dashAbility: AbilityWithCooldownComponent

func physics_update(_delta: float) -> void:
	if inputComponent.move_dir == Vector2.ZERO:
		switchState(idleState)
		pass
	if inputComponent.dash_pressed:
		if dashAbility.canActivate():
			switchState(dashState)
		pass
	pass

func getName() -> String:
	return "PlayerMoveState"
