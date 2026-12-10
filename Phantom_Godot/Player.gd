extends CharacterBody3D

var gravity = 15
var speed = 2
var jump_height = 700
var friction = 0.9

func _physics_process(delta: float) -> void:
	print("TEST")
	if not is_on_floor():
		velocity.y -= gravity * delta 
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y += jump_height * delta
	if Input.is_action_pressed("Forward"):
		velocity.z -= speed
		if velocity.z <= -10:
			velocity.z = -10
	if Input.is_action_pressed("Backwards"):
		velocity.z += speed
		if velocity.z >= 10:
			velocity.z = 10
	if Input.is_action_pressed("Left"):
		velocity.x -= speed
		if velocity.x <= -10:
			velocity.x = -10
	if Input.is_action_pressed("Right"):
		velocity.x += speed
		if velocity.x >= 10:
			velocity.x = 10
	
	else:
		velocity.z *= friction
		velocity.x *= friction
	
	
	move_and_slide()
