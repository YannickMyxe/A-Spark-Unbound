class_name FacingComponent extends Node

# The Node2D containing everything that should mirror horizontally.
@export var facing_root: Node2D

signal vertical_look_direction_changed(direction: LookDirectionVertical)
signal horizontal_look_direction_changed(direction: LookDirectionHorizontal)

enum LookDirectionVertical {
	NEUTRAL, UP, DOWN
}

enum LookDirectionHorizontal {
	LEFT, RIGHT
}

# Locals
var _original_scale := Vector2.ONE
var horizontal_look_direction: LookDirectionHorizontal = LookDirectionHorizontal.RIGHT
var vertical_look_direction: LookDirectionVertical = LookDirectionVertical.NEUTRAL

func _ready() -> void:
	if facing_root != null:
		_original_scale = facing_root.scale
		_apply_horizontal_facing()


# Used when receiving a complete direction vector, for example player input.
func look_direction(direction: Vector2) -> void:
	look_horizontal(direction.x)

	if direction.y < 0.0:
		_update_vertical(LookDirectionVertical.UP)
	elif direction.y > 0.0:
		_update_vertical(LookDirectionVertical.DOWN)
	else:
		_update_vertical(LookDirectionVertical.NEUTRAL)


# Used when only horizontal facing matters, for example enemy AI.
func look_horizontal(direction: float) -> void:
	if is_zero_approx(direction):
		return

	if direction > 0.0:
		_update_horizontal(LookDirectionHorizontal.RIGHT)
	else:
		_update_horizontal(LookDirectionHorizontal.LEFT)


func _update_horizontal(direction: LookDirectionHorizontal) -> void:
	if direction == horizontal_look_direction:
		return

	horizontal_look_direction = direction

	_apply_horizontal_facing()
	horizontal_look_direction_changed.emit(direction)


func _update_vertical(direction: LookDirectionVertical) -> void:
	if direction == vertical_look_direction:
		return

	vertical_look_direction = direction
	vertical_look_direction_changed.emit(direction)


func _apply_horizontal_facing() -> void:
	if facing_root == null:
		return

	var direction_sign := -1.0 if horizontal_look_direction == LookDirectionHorizontal.LEFT else 1.0

	facing_root.scale.x = absf(_original_scale.x) * direction_sign


func facing_direction_vector() -> Vector2:
	if horizontal_look_direction == LookDirectionHorizontal.LEFT:
		return Vector2.LEFT

	return Vector2.RIGHT


func facing_direction() -> LookDirectionHorizontal:
	return horizontal_look_direction