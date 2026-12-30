class_name EnemyBase extends CharacterBody2D

# Components
@onready var health: HealthComponent = %HealthComponent
@onready var hurtbox: HurtboxComponent = %HurtboxComponent
@onready var detection_area: Area2D = %DetectionArea
@onready var facing: FacingComponent = %FacingComponent
@onready var motor: CharacterMotorComponent = %CharacterMotorComponent
@onready var knockback: KnockbackComponent = %KnockbackComponent
@onready var hit_stun: HitStunComponent = %HitStunComponent
@onready var invulnerability: InvulnerabilityComponent = %InvulnerabilityComponent
@onready var hitbox: HitboxComponent = %HitboxComponent

@export var attacks: Array[AttackData] = []
@onready var hitbox_shape: CollisionShape2D = %HitboxComponent.get_node("CollisionShape2D")
var target: CharacterBody2D = null

@export var disengage_range: float = 355
@export var movement_speed: float = 45
@export var preferred_engagement_distance: float = 65.0

@export_group("Attack Visual Effects")
@export var slash_effect_scene: PackedScene

func _ready() -> void:
	health.health_changed.connect(_on_hp_change)
	hurtbox.on_hit_received.connect(_on_hit_received)
	health.dead.connect(on_enemy_death)

	# connect player detection
	detection_area.body_entered.connect(_on_body_entered)
	detection_area.body_exited.connect(_on_body_exited)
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
	return preferred_engagement_distance

func _on_hit_received(other_hitbox: HitboxComponent) -> void:

	health.damage(other_hitbox.damage)

	var attacker := other_hitbox.get_source_body()
	
	# If not alive stop invulnerability, knockback and hitstun
	if not health.isAlive(): return

	# Start the invulnerability period.
	invulnerability.start_invulnerability_timer()

	if is_instance_valid(attacker):
		var horizontal_direction := signf(
				global_position.x - attacker.global_position.x
		)

		if is_zero_approx(horizontal_direction):
			horizontal_direction = 1.0

		var direction := Vector2(horizontal_direction, -0.25)

		if other_hitbox.knockback_strength > 0.0:
			knockback.apply_knockback(
					direction,
					other_hitbox.knockback_strength
			)

	if other_hitbox.hit_stun_duration > 0.0:
		hit_stun.apply_stun(other_hitbox.hit_stun_duration)
		_on_stun_applied()
	pass

func _on_stun_applied() -> void:
	pass

func spawn_slash_effect(
		local_position: Vector2,
		lifetime: float
) -> void:
	if slash_effect_scene == null:
		return

	var slash := slash_effect_scene.instantiate() as Line2D

	if slash == null:
		return

	var world := get_tree().current_scene

	if world == null:
		slash.free()
		return

	var attack_pivot := facing.facing_root
	var direction := facing.facing_direction_vector().x

	# Set lifetime before adding to the scene tree.
	slash.lifetime = lifetime

	world.add_child(slash)

	slash.global_position = attack_pivot.to_global(local_position)
	slash.scale.x = direction
	pass