class_name AttackData extends Resource

@export var weight: float = 1
@export var damage: float = 10
@export_group("Range")
@export var min_range: float = 0
@export var max_range: float = 75
@export_group("Combat")
@export var preferred_engagement_distance: float = 65.0
@export_group("Timing")
@export var telegraph: float = 0.45
@export var active: float = 0.15
@export var recovery: float = 0.65
@export var cooldown: float = 1.0
@export_group("Hitbox")
@export var hitbox_size := Vector2(60, 60)
@export var hitbox_offset := Vector2(45, -7)
@export_group("Lunge")
@export var lunge_speed: float = 0
@export_group("Hit Reaction")
@export_range(0.0, 2000.0, 1.0)
var knockback_strength: float = 300.0
@export_range(0.0, 2.0, 0.01)
var hit_stun_duration: float = 0.2
@export_group("Visual Effects")
@export_range(0.05, 1.0, 0.01)
var slash_lifetime: float = 0.16