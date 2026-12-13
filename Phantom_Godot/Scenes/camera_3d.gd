extends Camera3D

var time = 0
var speed_y = 10
var speed_x = 5
var strength_y : float = 0.05
var strength_x : float = 0.03

func _process(delta: float) -> void:
	if Input.is_action_pressed("Forward") or Input.is_action_pressed("Backwards") or Input.is_action_pressed("Left") or Input.is_action_pressed("Right"):
		position.y = sin(time * speed_y) * strength_y
		position.x = sin(time * speed_x) * strength_x
		time += delta
	if Input.is_action_pressed("Sprint"):
		strength_y = 0.07
		strength_x = 0.035
		speed_y = 12
	else:
		strength_y = 0.04
		strength_x = 0.03
		speed_y = 10
			
			
			#position.y = sin(time * speed_y) * (strength_y + 0.02)
			#position.x = sin(time * speed_x) * (strength_x + 0.005)
			#time += delta
