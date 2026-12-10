extends CharacterBody3D

var gravity = 15
var speed = 25
var jump_height = 550
var friction = 0.9
var acceleration = 68
var air_control = 5.8
@export var sensitivity = 0.5
@export var min_angle = -80
@export var max_angle = 90
@onready var head = $Head
@onready var hand_anims = $AnimationPlayer
var look_rot : Vector2
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var walking = false


func ready() -> void:
	pass
	

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta 

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y += jump_height * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("Left", "Right", "Forward", "Backwards")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	var target_vel = direction * speed
	var horizontal_vel = Vector3(velocity.x, 0, velocity.z)
	if is_on_floor():
		horizontal_vel = horizontal_vel.move_toward(target_vel, acceleration * delta)
		velocity.x = horizontal_vel.x
		velocity.z = horizontal_vel.z
		if direction:
			hand_anims.play("Hand")
		else:
			hand_anims.pause()
		
	else:
		if direction:
			horizontal_vel = horizontal_vel.move_toward(target_vel, air_control * delta)
		horizontal_vel = horizontal_vel.move_toward(Vector3.ZERO, air_control * delta)
		velocity.x = horizontal_vel.x
		velocity.z = horizontal_vel.z
	#if direction:
	#	velocity.x += direction.x * speed
	#	velocity.z += direction.z * speed

	#else:
		#velocity.x = move_toward(velocity.x, 0, speed)
		#velocity.z = move_toward(velocity.z, 0, speed)

	#	velocity.z *= friction
	#	velocity.x *= friction
	
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		head.rotation_degrees.x = look_rot.x
		rotation_degrees.y = look_rot.y
	move_and_slide()
	



func _process(delta: float) -> void:
	#if walking == true:
		#hand1_anims.play("Hand1")
		#hand2_anims.play("Hand2")
	#else:
		#hand1_anims.play("RESET")
		#hand2_anims.play("RESET")
		
	if Input.is_action_pressed("Sprint"):
		speed = 40
	else:
		speed = 25
	if Input.is_action_just_pressed("esc"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if Input.is_action_just_pressed("left_click"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		

func _input(event):
	if event is InputEventMouseMotion:
		look_rot.y -= (event.relative.x * sensitivity)
		look_rot.x -= (event.relative.y * sensitivity)
		look_rot.x = clamp(look_rot.x, min_angle, max_angle)
		
