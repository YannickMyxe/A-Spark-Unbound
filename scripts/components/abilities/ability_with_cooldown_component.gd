class_name AbilityWithCooldownComponent extends AbilityComponent

@export var cooldown : Timer

signal cooldownEnded

func _ready() -> void:
	cooldown.timeout.connect(reset)

func activate() -> void:
	if not canActivate(): return
	
	super.activate()
	cooldown.start()
	pass
	
func canActivate() -> bool:
	if not hasUnlocked():
		print("Ability not unlocked")
		return false
	
	if cooldown.time_left != 0.0:
		print("Cooldown:", cooldown.time_left)
		return false
	
	return true

func reset() -> void:
	cooldown.stop()
	cooldownEnded.emit()
	pass
