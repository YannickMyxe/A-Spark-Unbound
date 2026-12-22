class_name PlayerHud extends Control

@export var player: Player
@onready var progressBar : TextureProgressBar = %HpBar

func _ready() -> void:
	player.health.health_changed.connect(_onHealthChange)
	_onHealthChange(player.health.health, player.health.max_health)
	pass

func _onHealthChange(current: float, max_hp: float) -> void:
	progressBar.max_value = max_hp
	progressBar.value = current
	pass
