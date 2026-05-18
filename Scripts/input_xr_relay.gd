extends Node

# ============================================
# SIGNALS
# ============================================

# Signal joystick
signal right_hand_joystick_update(joystick: Vector2)

# Signal trigger
# Envoie une valeur entre 0.0 et 1.0
signal right_trigger_update(value: float)

# Signal lorsque le trigger est touché
signal right_trigger_touched(is_touched: bool)


# ============================================
# VARIABLES EXPORTÉES
# ============================================

@export var left_hand: XRController3D
@export var right_hand: XRController3D
@export var label_debug: Label3D


# ============================================
# PROCESS
# ============================================

func _process(delta: float) -> void:
	
	# ----------------------------------------
	# JOYSTICK
	# ----------------------------------------
	
	var joystick: Vector2 = get_right_joystick_2d_value()
	
	right_hand_joystick_update.emit(joystick)
	
	
	# ----------------------------------------
	# TRIGGER
	# ----------------------------------------
	
	# Récupère la pression du trigger
	var trigger_value := get_right_trigger_value()
	
	# Envoie le signal
	right_trigger_update.emit(trigger_value)
	
	
	# ----------------------------------------
	# TRIGGER TOUCH
	# ----------------------------------------
	
	var is_trigger_touched := is_right_trigger_touched()
	
	right_trigger_touched.emit(is_trigger_touched)
	
	
	# ----------------------------------------
	# DEBUG
	# ----------------------------------------
	
	if label_debug != null:
		
		label_debug.text = \
		"Joystick : " + str(joystick) + "\n" + \
		"Trigger : " + str(trigger_value) + "\n" + \
		"Touched : " + str(is_trigger_touched)


# ============================================
# JOYSTICK
# ============================================

func get_right_joystick_2d_value() -> Vector2:
	
	if not right_hand:
		return Vector2.ZERO
	
	for name in ["primary", "thumbstick", "joystick", "secondary"]:
		
		var value = right_hand.get_vector2(name)
		
		# Deadzone
		if value.length() > 0.01:
			return value
	
	return Vector2.ZERO


# ============================================
# TRIGGER VALUE
# ============================================

# Retourne la pression du trigger
# 0.0 = pas appuyé
# 1.0 = complètement appuyé
func get_right_trigger_value() -> float:
	
	if not right_hand:
		return 0.0
	
	
	# Noms possibles selon le casque VR
	for name in ["trigger", "grip", "trigger_click"]:
		
		var value = right_hand.get_float(name)
		
		# Ignore petites valeurs parasites
		if value > 0.01:
			return value
	
	return 0.0


# ============================================
# TRIGGER TOUCH
# ============================================

# Détecte si le doigt touche le trigger
func is_right_trigger_touched() -> bool:
	
	if not right_hand:
		return false
	
	
	# Selon les plateformes VR
	for name in ["trigger_touch", "trigger_touched"]:
		
		if right_hand.is_button_pressed(name):
			return true
	
	return false
