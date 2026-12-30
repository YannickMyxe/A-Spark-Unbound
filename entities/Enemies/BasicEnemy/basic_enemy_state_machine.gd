class_name BasicEnemyStateMachine extends Node

@export var initial_state: State
var current_state: State
@export var idle_state: State

func _ready() -> void:
	for child: State in get_children():
		child.SwitchState.connect(switch_state)

	switch_state(initial_state)
	pass

func switch_state(new_state: State) -> void:
	if (new_state == current_state): return

	# print("Switching state: %s -> %s" % [_get_state_name(current_state), _get_state_name(new_state)])

	if current_state:
		current_state.exitState()

	current_state = new_state

	if current_state:
		current_state.enterState()

	pass

func _get_state_name(state: State) -> String:
	if state:
		return state.getName()
	return "NULL"


func physics_update(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)
