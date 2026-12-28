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