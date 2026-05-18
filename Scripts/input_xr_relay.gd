extends Node


signal right_hand_joystick_update(joystick: Vector2)




@export var left_hand: XRController3D

@export var right_hand: XRController3D


@export var label_debug: Label3D





func _process(delta: float) -> void:
	
	
	var joystick: Vector2 = get_right_joystick_2d_value()
	
	right_hand_joystick_update.emit(joystick)
	
	
	if label_debug != null:
		
		label_debug.text = str(joystick)


func get_right_joystick_2d_value() -> Vector2:
	
	if not right_hand:
		
		return Vector2.ZERO
	
	
	for name in ["primary", "thumbstick", "joystick", "secondary"]:
		
		var value = right_hand.get_vector2(name)
		
		
		#
		if value.length() > 0.01:
			
			return value
	
	
	return Vector2.ZERO
