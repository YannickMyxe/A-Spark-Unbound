class_name HitStunComponent
extends Node

@export var stun_timer: Timer # Set to One-shot
signal hit_stun_expired

var _default_duration: float = 0.0

func _ready() -> void:
	if stun_timer == null:
		push_error("HitStun-Component requires a timer to work")
		return
	
	_default_duration = stun_timer.wait_time

	stun_timer.timeout.connect(_on_stun_timeout)
	pass

var is_stunned: bool:
	get:
		return (
			is_instance_valid(stun_timer)
			and not stun_timer.is_stopped()
		)
	
	
# Apply the stun for a given duration, -negatives will apply the timers wait_time instead
func apply_stun(duration: float = -1.0) -> void:
	if not is_instance_valid(stun_timer):
		return

	var requested_duration := (
		_default_duration
		if duration <= 0.0
		else duration
	)

	if requested_duration <= 0.0:
		push_error("Hit stun duration must be greater than zero!")
		return

	# Never shorten an existing stun. Keep the longest stun timer
	var remaining_duration := maxf(
			stun_timer.time_left,
			requested_duration
	)

	stun_timer.start(remaining_duration)
	pass

func _on_stun_timeout() -> void:
	hit_stun_expired.emit()