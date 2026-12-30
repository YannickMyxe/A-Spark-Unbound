class_name Player extends CharacterBody2D

@onready var health: HealthComponent = %HealthComponent
@onready var inputComponent: InputComponent = %InputComponent
@onready var movement: PlayerMovementComponent = %PlayerMovementComponent
@onready var motor: CharacterMotorComponent = %CharacterMotorComponent
@onready var dashAbility: DashAbilityComponent = %DashAbilityComponent
@onready var hurtBox: HurtboxComponent = %HurtboxComponent
@onready var stateMachine: PlayerStateMachine = %PlayerStateMachine
@onready var facing: FacingComponent = %FacingComponent
@onready var invulnerability: InvulnerabilityComponent = %InvulnerabilityComponent
@onready var knockbackComponent: KnockbackComponent = %KnockbackComponent
@onready var hitStunComponent: HitStunComponent = %HitStunComponent

# Player weapon
@export var starting_weapon: WeaponDefinition
@onready var weapon_holder: Node2D = %WeaponHolder
var weapon: WeaponComponent

func _ready() -> void:
	dashAbility.dash_speed = movement.speed
	hurtBox.on_hit_received.connect(_on_hit_damage_player)
	health.dead.connect(_player_died)

	if starting_weapon != null:
		equip_weapon(starting_weapon)
	else:
		push_error("Player has no starting weapon assigned!")
	pass

func _physics_process(delta: float) -> void:
	inputComponent.update()

	# Pass input to the appropriate components
	movement.direction = inputComponent.move_dir
	movement.wants_to_jump = inputComponent.jump_pressed

	facing.look_direction(inputComponent.move_dir)

	# First: let state_machine handle player state
	stateMachine.physics_update(delta)
	
	# Second: Let movementComponent apply the movement
	movement.tick(delta)
	
	# Update knockback.
	knockbackComponent.update_knockback(delta)

	# Execute movement
	motor.tick(delta)

	if inputComponent.attack_pressed and is_instance_valid(weapon):
		weapon.attack()

	pass

func _on_hit_damage_player(hit_box: HitboxComponent) -> void:
	if invulnerability.is_invulnerable():
		print("Cannot damage the player, invulnerable")
		return

	health.damage(hit_box.damage)

	# Apply Knockback and HitStun
	_apply_hit_reaction(hit_box)

	invulnerability.start_invulnerability_timer()
	print("Player hit starting invulnerability timer: %s sec" % [invulnerability.invulnerability_timer.wait_time])
	pass

func _player_died() -> void:
	print("Player died")
	health.reset_health()
	pass

func _h_dir_changed(dir: FacingComponent.LookDirectionHorizontal) -> void:
	pass

func _v_dir_changed(dir: FacingComponent.LookDirectionVertical) -> void:
	pass

func equip_weapon(newWeapon: WeaponDefinition) -> void:
	if newWeapon == null:
		return

	if newWeapon.weapon_scene == null:
		push_error("Weapon has no scene assigned!")
		return

	# Remove the currently equipped weapon.
	if is_instance_valid(weapon):
		weapon.queue_free()

	# Create the new weapon.
	var instance: Node = newWeapon.weapon_scene.instantiate()

	if not instance is WeaponComponent:
		push_error("Weapon scene does not contain a WeaponComponent!")
		instance.free()
		return

	weapon = instance as WeaponComponent

	# Give the weapon its definition.
	weapon.configure(newWeapon)

	# Add it to the player.
	weapon_holder.add_child(weapon)

	# Set the weapon pos and scale
	weapon.position = newWeapon.equip_position
	weapon.scale = newWeapon.equip_scale

	pass

func _apply_hit_reaction(hit_box: HitboxComponent) -> void:
	var attacker := hit_box.get_source_body()

	# Calculate knockback direction.
	if is_instance_valid(attacker):

		var horizontal_direction := signf(
				global_position.x - attacker.global_position.x
		)

		if is_zero_approx(horizontal_direction):
			horizontal_direction = 1.0

		var direction := Vector2(
				horizontal_direction,
				-0.25
		)

		# Apply knockback.
		if hit_box.knockback_strength > 0.0:
			knockbackComponent.apply_knockback(
					direction,
					hit_box.knockback_strength
			)

		# Apply hit stun.
		if hit_box.hit_stun_duration > 0.0:
			hitStunComponent.apply_stun(
					hit_box.hit_stun_duration
			)

	pass
