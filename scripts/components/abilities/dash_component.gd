class_name DashAbilityComponent extends AbilityWithCooldownComponent

@export var body: CharacterBody2D
@export var allow_dash := true
@export var dash_multiplier: float = 2.0

var direction := Vector2.ZERO
var speed: float = 255.0

func tick(_delta: float) -> void:
	if body == null or not allow_dash:
		return
	
	body.velocity.x = direction.x * speed * dash_multiplier
	
	body.move_and_slide()
	pass
