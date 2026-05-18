extends Node

signal joystick_uptade(joystick: Vector2)

@export var input_map_rotate_left: String = "rotate_left"
@export var input_map_rotate_right: String = "rotate_right"
@export var input_map_move_forward: String = "move_forward"
@export var input_map_move_backward: String = "move_backward"



func _process(delta: float) -> void:
	var joystick_rotate: Vector2 = Input.get_vector(
		input_map_rotate_left, 
		input_map_move_backward, 
		input_map_move_forward,
		input_map_rotate_right)
		
	joystick_uptade.emit(joystick_rotate)
