class_name Player extends CharacterBody2D

@onready var health: HealthComponent = %HealthComponent
@onready var inputComponent: InputComponent = %InputComponent
@onready var movement: MovementComponent = %MovementComponent
@onready var dashAbility: DashAbilityComponent = %DashAbilityComponent
@onready var hurtBox: HurtboxComponent = %HurtboxComponent
@onready var weapon : WeaponComponent = %WeaponSword
@onready var stateMachine : PlayerStateMachine = %PlayerStateMachine

func _ready() -> void:
	dashAbility.dash_speed = movement.speed
	hurtBox.on_hit_recieved.connect(_on_hit_damage_player)
	health.dead.connect(_player_died)
	
	movement.VerticalLookDirectionChanged.connect(_v_dir_changed)
	movement.HorizontalLookDirectionChanged.connect(_h_dir_changed)
	pass

func _physics_process(delta: float) -> void:
	inputComponent.update()
	
	movement.direction = inputComponent.move_dir
	movement.wants_to_jump = inputComponent.jump_pressed
	
	# First: let state_machine handle player state
	stateMachine.physics_update(delta)
	
	# Second: Let movementCompontent apply the movement
	movement.tick(delta)  
	
	if (inputComponent.attack_pressed):
		weapon.attack()
		
	pass

func _on_hit_damage_player(hit_box: HitboxComponent) -> void:
	health.damage(hit_box.damage)
	pass

func _player_died() -> void:
	print("Player died")
	hurtBox.invincible = true
	pass
	
func _h_dir_changed(dir: MovementComponent.LookDirectionHorizontal) -> void:
	movement.showDirection()
	pass

func _v_dir_changed(dir: MovementComponent.LookDirectionVertical) -> void:
	movement.showDirection()
	pass
