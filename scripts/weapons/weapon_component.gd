@abstract
class_name WeaponComponent extends Node

@export var speed_multiplier: float = 1.0

@export var animation: AnimationPlayer
@export var hitbox: HitboxComponent
@export var shape: CollisionShape2D

@export_group("Attack Visual Effects")
@export var slash_effect_scene: PackedScene

signal attack_finished(animation_name: StringName)

var definition: WeaponDefinition

# Runtime state
var cooldowns: Dictionary[String, float] = {}
var active_attack: WeaponAttackDefinition
var is_attacking: bool = false

func configure(new_definition: WeaponDefinition) -> void:
	definition = new_definition

func _ready() -> void:
	if definition == null:
		push_error("Weapon has no WeaponDefinition!")
		return

	hitbox.damage = definition.base_damage
	shape.disabled = true

	animation.animation_finished.connect(_on_animation_finished)
	pass

@abstract
func attack() -> void

func playAnimation(animation_name: StringName) -> void:
	var playback_speed := (
			speed_multiplier * definition.attack_speed_multiplier
	)

	print("Playing attack at speed: ", playback_speed)
	
	animation.play(animation_name, -1.0, playback_speed)
	pass

func _on_animation_finished(animation_name: StringName) -> void:

	if active_attack == null:
		return

	if animation_name != active_attack.animation_name:
		return

	is_attacking = false
	active_attack = null

	attack_finished.emit(animation_name)
	pass


func use_attack(attack_id: StringName) -> bool:
	if definition == null:
		print("Attack definition is null")
		return false

	if is_attacking:
		print("Already attacking | ", active_attack.id, " | Cooldown: ", cooldowns.get(attack_id, 0.0))
		return false

	if cooldowns.has(attack_id):
		print("Attack on cooldown: ", attack_id,
				" | Remaining: ", cooldowns[attack_id])
		return false

	var attack_definition: WeaponAttackDefinition = null

	for atk in definition.attacks:
		if atk.id == attack_id:
			attack_definition = atk
			break

	if attack_definition == null:
		push_warning("Unknown weapon attack: " + str(attack_id))
		return false

	# For now, this weapon component supports melee attacks.
	if attack_definition.attack_type != WeaponAttackDefinition.AttackType.MELEE:
		push_warning("This weapon component only supports melee attacks.")
		return false

	if not animation.has_animation(attack_definition.animation_name):
		push_error("Missing animation: " + str(attack_definition.animation_name))
		return false

	# Configure the hitbox for this specific attack.
	hitbox.apply_stats(
		definition.base_damage * attack_definition.damage_multiplier,
		attack_definition.knockback_strength,
		attack_definition.hit_stun_duration
	)

	# Start attack.
	is_attacking = true
	active_attack = attack_definition

	if attack_definition.cooldown > 0.0:
		cooldowns[attack_id] = attack_definition.cooldown

	animation.play(
			attack_definition.animation_name,
			-1.0,
			definition.attack_speed_multiplier
	)

	return true


func _process(delta: float) -> void:
	# Update individual attack cooldowns.
	for attack_id in cooldowns.keys():
		var remaining: float = cooldowns[attack_id] - delta

		# Remove cooldown from the list
		if remaining <= 0.0:
			cooldowns.erase(attack_id)
		else:
			# Update the remaining cooldown
			cooldowns[attack_id] = remaining
	pass

func spawn_slash_effect() -> void:
	if slash_effect_scene == null:
		return

	var weapon_node := self
	if weapon_node == null:
		return

	var slash := slash_effect_scene.instantiate() as Line2D

	if slash == null:
		return

	var world := get_tree().current_scene

	if world == null:
		slash.free()
		return

	# Determine which direction the player is facing.
	var direction := signf(weapon_node.global_transform.x.x)

	if is_zero_approx(direction):
		direction = 1.0

	# Get lifetime from the current attack.
	if active_attack != null:
		slash.lifetime = active_attack.slash_lifetime

	# Add it to the world, not the weapon.
	# This prevents the weapon's 0.28 scale from shrinking the effect.
	world.add_child(slash)

	slash.global_position = weapon_node.global_position
	slash.scale.x = direction