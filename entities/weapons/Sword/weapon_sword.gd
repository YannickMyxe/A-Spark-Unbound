class_name WeaponSword extends WeaponComponent

func _ready() -> void:
	super._ready()
	attack_finished.connect(_reset)
	# animation.animation_finished.connect(_reset)
	pass

func attack() -> void:
	playAnimation(&"light")
	pass

func _reset(animationName: StringName) -> void:
	animation.play("RESET")
	pass
