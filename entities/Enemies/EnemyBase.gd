class_name EnemyBase extends Node

@export var health: HealthComponent
@export var hurtbox: HurtboxComponent

@export var detection_range : float = 255
@export var attack_range : float = 55
@export var movement_speed : float = 90
@export var attack_telegraph : float = 0.45
@export var attack_active_duration : float = 0.15
@export var recovery_duration : float = 0.65
@export var Disengage_range : float = 355

var target : CharacterBody2D

func _ready() -> void:
	health.health_changed.connect(_on_hp_change)
	hurtbox.on_hit_recieved.connect(_on_hit_received)
	health.dead.connect(on_enemy_death)
	target = get_tree().get_first_node_in_group("player") as CharacterBody2D
	
	if not target:
		push_warning("Enemy could not find the Player!")
	pass

func _on_hit_received(hitbox: HitboxComponent) -> void:
	health.damage(hitbox.damage)
	pass

func _on_hp_change(current: float, max_hp: float) -> void:
	health.printHp("Enemy HP")
	pass

func on_enemy_death() -> void:
	queue_free()
	pass
