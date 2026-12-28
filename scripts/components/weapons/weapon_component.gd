@abstract
class_name WeaponComponent extends Node

@export var damage: float
@export var speed_multiplier: float = 1.0

@export var animation: AnimationPlayer
@export var hitbox: HitboxComponent
@export var shape: CollisionShape2D

signal attack_finished(animation_name: StringName)

func _ready() -> void:
	hitbox.damage = damage
	shape.disabled = true
	animation.animation_finished.connect(on_animation_finished)
	pass

@abstract
func attack() -> void

func playAnimation(animation_name: StringName) -> void:
	animation.play(animation_name, -1.0,speed_multiplier)
	pass

func on_animation_finished(animationName: StringName) -> void:
	if (animationName == "RESET"): return
	attack_finished.emit(animationName)
	pass
