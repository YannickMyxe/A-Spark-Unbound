class_name AbilityComponent extends Node

@export var unlocked := false

func unlockAbility() -> void:
	unlocked = true
	pass

func activate() -> void:
	pass

func hasUnlocked() -> bool:
	return unlocked
