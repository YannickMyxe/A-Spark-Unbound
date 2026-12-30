class_name HitboxComponent extends Area2D

signal hit_detected(hurtbox: HurtboxComponent)

@export var damage: float

@export_group("Hit Reaction")

@export_range(0.0, 2000.0, 1.0)
var knockback_strength: float = 0.0

@export_range(0.0, 2.0, 0.01)
var hit_stun_duration: float = 0.0

func _init() -> void:
	monitoring = true
	monitorable = false
	area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area2D) -> void:
	if not area is HurtboxComponent:
		return

	var hurtbox := area as HurtboxComponent

	hurtbox.process_hit(self)
	hit_detected.emit(hurtbox)
	pass

func get_source_body() -> CharacterBody2D:
	var node: Node = get_parent()

	while node != null:
		if node is CharacterBody2D:
			return node as CharacterBody2D

		node = node.get_parent()

	return null

func apply_stats(damage_amount: float, knockback: float, hitStun: float) -> void:
	damage = damage_amount
	knockback_strength = knockback
	hit_stun_duration = hitStun
	pass
