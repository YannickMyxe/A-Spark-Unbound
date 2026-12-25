class_name AttackData extends Resource

@export var damage: float = 10
@export_group("Range")
@export var min_range: float = 0
@export var max_range: float = 75
@export_group("Timing")
@export var telegraph: float = 0.45
@export var active: float = 0.15
@export var recovery: float = 0.65
@export var cooldown: float = 1.0
@export_group("Hitbox and movement")
@export var hitbox_size := Vector2(60, 60)
@export var hitbox_offset := Vector2(45, -7)
@export var lunge_speed: float = 0
@export var weight: float = 1