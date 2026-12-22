class_name EnemyBase extends Node

@export var health: HealthComponent
@export var hurtbox: HurtboxComponent

func _ready() -> void:
	health.health_changed.connect(_on_hp_change)
	hurtbox.on_hit_recieved.connect(_on_hit_received)
	health.dead.connect(on_enemy_death)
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
