class_name WeaponAttackDefinition extends Resource

enum AttackType {
	MELEE,
	PROJECTILE,
	AREA,
	CHANNELLED
}

@export var id: StringName
@export var attack_type: AttackType

# The animation to play in the weapon's AnimationPlayer.
@export var animation_name: StringName

# Damage is multiplied by the weapon's base damage.
@export var damage_multiplier: float = 1.0

# Minimum time between uses of this attack.
@export var cooldown: float = 0.0

# Energy required to execute this attack.
@export var energy_cost: float = 0.0

@export_group("Hit Reaction")
@export_range(0.0, 2000.0, 1.0)
var knockback_strength: float = 0.0
@export_range(0.0, 2.0, 0.01)
var hit_stun_duration: float = 0.0
@export_group("Visual Effects")
@export_range(0.05, 1.0, 0.01)
var slash_lifetime: float = 0.16