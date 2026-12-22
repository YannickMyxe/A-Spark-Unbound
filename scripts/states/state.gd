# Abstract Class
class_name State extends Node

signal SwitchState(nextState: State)

func enterState() -> void:
	pass
	
func exitState() -> void:
	pass
	
func update(_delta: float) -> void:
	pass
	
func update_pysics(_delta: float) -> void:
	pass
	
func getName() -> String:
	return "State"

func switchState(nextState) -> void:
	SwitchState.emit(nextState)
	pass

func changeSate(nexState) -> void:
	switchState(nexState)
	pass
