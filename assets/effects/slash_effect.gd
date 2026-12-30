class_name SlashEffect
extends Line2D

@export var lifetime: float = 0.32
@export var slash_width: float = 8.0


func _ready() -> void:
	# Shape of the slash.
	points = PackedVector2Array([
		Vector2(-35, -42),
		Vector2(-15, -51),
		Vector2(10, -48),
		Vector2(32, -34),
		Vector2(46, -12),
		Vector2(47, 12),
		Vector2(31, 35)
	])

	# Appearance.
	default_color = Color.WHITE
	width = slash_width
	antialiased = true

	# Taper the ends of the slash.
	var taper := Curve.new()
	taper.add_point(Vector2(0.0, 0.12))
	taper.add_point(Vector2(0.5, 1.0))
	taper.add_point(Vector2(1.0, 0.12))

	width_curve = taper

	# Fade away.
	var fade := create_tween()
	fade.tween_property(
			self,
			"modulate:a",
			0.0,
			lifetime
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

	fade.finished.connect(queue_free)