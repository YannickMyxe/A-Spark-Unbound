class_name HurtboxComponent extends Area2D

signal on_hit_received(hit_box: HitboxComponent)

func process_hit(hitbox: HitboxComponent) -> bool:
	on_hit_received.emit(hitbox)
	return true
