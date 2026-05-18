extends Node

@export var character: CharacterBody3D
@export var speedForward_ms: float = 0.5
@export_range(-1,1,0.1) var joystick_intensity: float = 0
@export var speedRotate_degree: float = 90
@export_range(-1,1,0.1) var joystick_rotate: float = 0

func _ready() -> void:
	if character == null:
		push_warning("character not found")

func set_joystick_forward(percentage: float):
	joystick_intensity = percentage

func set_joystick_rotate(percentage: float):
	joystick_rotate = percentage

func set_joystick_with_vector2(joystick: Vector2):
	joystick_rotate = joystick.x
	joystick_intensity = joystick.y


func _process(delta: float) -> void:
	var position: Vector3 = character.position
	var direction: Vector3 = -character.basis.z
	direction.y = 0
	position = position + direction * delta * speedForward_ms * joystick_intensity 
	character.position = position
	character.rotate_y(deg_to_rad(speedRotate_degree)*-delta*joystick_rotate)
	
