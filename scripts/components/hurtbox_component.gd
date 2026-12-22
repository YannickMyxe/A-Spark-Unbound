class_name HurtboxComponent extends Area2D

@export var invincible := false

signal on_hit_recieved(hit_box: HitboxComponent)

func process_hit(hitbox: HitboxComponent) -> void:
	if invincible: return
	on_hit_recieved.emit(hitbox)
	pass
