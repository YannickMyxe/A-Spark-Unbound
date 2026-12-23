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
	var was_alive := isAlive()
	
	health = clampf(health - damage_amount, 0.0, max_health)
	_emit()
	# Check if the entity was alive before taking lethal damage, 
	# only then emit the signal
	if was_alive and not isAlive():
		dead.emit()

func heal(heal_amount: float) -> void:
	health = clampf(health + heal_amount, 0.0, max_health)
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
