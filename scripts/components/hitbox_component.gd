class_name HitboxComponent extends Area2D

signal hit_detected(hurtbox: HurtboxComponent)

@export var damage: float


func _init() -> void:
	monitoring = true
	monitorable = false
	area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area2D) -> void:
	if not area is HurtboxComponent:
		return
	
	var hurtbox := area as HurtboxComponent
	if hurtbox.invincible:
		print("Hurtbox is invincible")
		return
	
	hurtbox.process_hit(self)
	hit_detected.emit(hurtbox)
	pass
