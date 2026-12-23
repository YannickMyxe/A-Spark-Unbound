class_name HealthComponent extends Node
var health: float = 0
@export var max_health: float = 0

signal health_changed(current: float, max_health: float)
signal dead

func _ready() -> void:
	reset_health()
	_emit()

func setHealth(new_hp: float) -> void: 
	health = new_hp

func damage(damage_amount: float) -> void:
	health -= damage_amount
	_emit()
	
	if !isAlive():
		dead.emit()

func heal(heal_amount: float) -> void:
	health += heal_amount
	
	# Clamp health to max hp
	if (health > max_health):
		health = max_health
	
	_emit()

func isAlive() -> bool: 
	return health > 0

func getHealth() -> float:
	return health
	
func getMaxHealth() -> float: 
	return max_health

func reset_health() -> void:
	health = max_health
	
func _emit() -> void:
	health_changed.emit(health, max_health)

func printHp(message: String = "HP") -> void:
	print("%s: %3d / %d" % [message, health, max_health])
	pass
