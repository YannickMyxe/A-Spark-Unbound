class_name HitStunComponent
extends Node

@export var stun_timer: Timer # Set to One-shot
signal hit_stun_expired

func _ready() -> void:
	if stun_timer == null:
		push_error("HitStun-Component requires a timer to work")
		return
	
	stun_timer.timeout.connect(hit_stun_expired.emit)
	pass

var is_stunned: bool:
	get: 
		return not stun_timer.is_stopped()
	
# Apply the stun for a given duration, -negatives will apply the timers wait_time instead
func apply_stun(duration: float = -1.0) -> void:
	stun_timer.start(duration)
	pass
	
