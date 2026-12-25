class_name EnemyBase extends CharacterBody2D

@onready var health: HealthComponent = %HealthComponent
@onready var hurtbox: HurtboxComponent = %HurtboxComponent
@onready var detection_area: Area2D = %DetectionArea
@onready var facing: FacingComponent = %FacingComponent

@export var attacks: Array[AttackData] = []
@onready var hitbox: HitboxComponent = %HitboxComponent
@onready var hitbox_shape: CollisionShape2D = %HitboxComponent.get_node("CollisionShape2D")
var target : CharacterBody2D = null

@export var disengage_range: float = 355
@export var movement_speed: float = 45

func _ready() -> void:
	health.health_changed.connect(_on_hp_change)
	hurtbox.on_hit_recieved.connect(_on_hit_received)
	health.dead.connect(on_enemy_death)

	# connect player detection
	detection_area.body_entered.connect(_on_body_entered)
	detection_area.body_exited.connect(_on_body_exited)
	

func _on_hit_received(hitbox: HitboxComponent) -> void:
	health.damage(hitbox.damage)
	pass

func _on_hp_change(current: float, max_hp: float) -> void:
	health.printHp("Enemy HP")
	pass

func on_enemy_death() -> void:
	queue_free()
	pass

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		target = body as CharacterBody2D
		print("Enemy detected player")
	pass

func _on_body_exited(body: Node2D) -> void:
	if body == target:
		print("Player left detection area")
	pass

func get_distance_to_target() -> float:
	if not is_instance_valid(target):
		return INF

	return global_position.distance_to(
			target.global_position
	)

func get_horizontal_distance_to_target() -> float:
	if not is_instance_valid(target):
		return INF
	
	return absf(target.global_position.x - global_position.x)

func get_stop_distance() -> float:
	if attacks.is_empty():
		return 0.0
	var closest := INF
	for attack in attacks:
		closest = minf(closest, attack.max_range)
	return closest
