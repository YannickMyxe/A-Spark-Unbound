class_name WeaponAttackDefinition extends Resource

enum AttackType {
	MELEE,
	PROJECTILE,
	AREA,
	CHANNELLED
}

@export var id: StringName
@export var attack_type: AttackType

# The name of the animation that needs to play
@export var animation_name: StringName

@export var damage: float = 5.0
@export var energy_cost: float = 0.0
@export var cooldown: float = 0.0