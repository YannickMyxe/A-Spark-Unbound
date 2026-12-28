class_name WeaponDefinition extends Resource

@export var id: StringName
@export var display_name: String
@export var description: String

@export var icon: Texture2D

# The actual weapon scene.
@export var weapon_scene: PackedScene

# General weapon statistics.
@export var base_damage: float = 5.0
@export var attack_speed_multiplier: float = 1.0

# Resource consumption.
@export var special_energy_cost: float = 0.0

# Every attack this weapon can perform.
@export var attacks: Array[WeaponAttackDefinition] = []

@export_group("Visuals")
@export var equip_position: Vector2 = Vector2.ZERO
@export var equip_scale: Vector2 = Vector2.ONE