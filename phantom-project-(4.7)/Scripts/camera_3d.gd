extends Camera3D

var time

func _process(delta: float) -> void:
	position.y = sin(time * Global.)
	time += 0.1
