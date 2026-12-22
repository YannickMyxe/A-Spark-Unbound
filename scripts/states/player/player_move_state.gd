class_name PlayerMoveState extends State

@onready var inputComponent: InputComponent = %InputComponent
@export var idleState: State

func update(_delta: float) -> void:
	if inputComponent.move_dir == Vector2.ZERO:
		switchState(idleState)
		pass
	if inputComponent.dash_pressed:
		switchState(idleState)
		pass
	pass

func getName() -> String:
	return "PlayerMoveState"
