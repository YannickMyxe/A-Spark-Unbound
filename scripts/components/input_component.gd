class_name InputComponent extends Node

var move_dir: Vector2 = Vector2.ZERO
var jump_pressed := false
var dash_pressed := false
var attack_pressed := false

func update() -> void:
	move_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	jump_pressed = Input.is_action_just_pressed("move_jump")
	dash_pressed = Input.is_action_just_pressed("ability_dash")
	attack_pressed = Input.is_action_just_pressed("player_attack")
	# print(move_dir, " ", jump_pressed)
