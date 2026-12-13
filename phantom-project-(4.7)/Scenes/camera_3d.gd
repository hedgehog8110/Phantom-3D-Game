extends Camera3D

var time = 0

func _process(delta: float) -> void:
	
	if Input.is_action_pressed("Forward") or Input.is_action_pressed("Backwards") or Input.is_action_pressed("Left") or Input.is_action_pressed("Right"):
		position.y = sin(time * 5) * 0.1
		time += delta
		
