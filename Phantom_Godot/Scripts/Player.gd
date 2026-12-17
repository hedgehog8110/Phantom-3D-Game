extends CharacterBody3D

var prev_pos_x
var prev_pos_z
var player_speed_x
var player_speed_z
var gravity = 15
var speed = 10
var jump_height = 550
var friction = 0.9
var acceleration = 1000
var air_control = 100
@export var sensitivity = 0.5
@export var min_angle : int = -80
@export var max_angle : int = 90
@onready var head = $Head
@onready var player_anims = $AnimationPlayer
@onready var camera_pos = $Head/Camera3D
@onready var shape1 = $CollisionShape3D
@onready var shape2 = $CollisionShape3D3
var look_rot : Vector2
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var walking = false
var sword_use_time = 0
var sword_stashed = false
var sword_cooldown = 200
var sword_buffer = false
@export var stashed = false


func ready() -> void:
	speed_check()
	shape2.disabled = false

func _physics_process(delta: float) -> void:
	
	#Global.player_vel_x = velocity.x
	#Global.player_vel_z = velocity.z
	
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
		if velocity.x > abs(0.5) or velocity.z > abs(0.5):
			#player_anims.play("Walk_camera")
			camera_pos = sin(delta)

	if Input.is_action_just_pressed("left_click") && Input.mouse_mode == Input.MOUSE_MODE_CAPTURED && sword_cooldown > 230 && not sword_stashed:
		player_anims.stop()
		player_anims.play("Sword attack")
		sword_use_time = 0
		sword_stashed = false
		sword_cooldown = 0
	if Input.is_action_just_pressed("left_click") && Input.mouse_mode == Input.MOUSE_MODE_CAPTURED && sword_cooldown > 230 && sword_stashed:
		#if stashed:
			player_anims.stop()
			player_anims.play("Sword grab")
			sword_use_time = 0
			sword_stashed = false
			sword_cooldown = -50
	if sword_buffer == false && Input.is_action_just_pressed("left_click") && Input.mouse_mode == Input.MOUSE_MODE_CAPTURED && sword_cooldown < 230 && sword_cooldown > 140:
		sword_buffer = true
	#print(stashed)
	if sword_buffer && sword_cooldown > 230:
		player_anims.stop()
		player_anims.play("Sword attack")
		sword_use_time = 0
		sword_stashed = false
		sword_cooldown = 0
		sword_buffer = false
	
	if sword_use_time > 1000 && not sword_stashed:
		player_anims.play("Stash sword")
		sword_stashed = true
	
		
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
		Global.direction = direction
	move_and_slide()
	



func _process(delta: float) -> void:
	
	Global.player_x = position.x
	Global.player_z = position.z
	sword_use_time += delta * 145
	sword_cooldown += delta * 145
	#if walking == true:
		#hand1_anims.play("Hand1")
		#hand2_anims.play("Hand2")
	#else:
		#hand1_anims.play("RESET")
		#hand2_anims.play("RESET")
		
	if Input.is_action_pressed("Sprint"):
		speed = 25
		if Input.is_action_just_pressed("Croutch"):
			shape1.disabled = true
			shape2.disabled = false
			
		else:
			shape1.disabled = false
			shape2.disabled = true
		#print((abs(velocity.x) * abs(velocity.z)))
		
		#if (abs(velocity.x) * abs(velocity.z)) / 2 > 10:
			#jump_height = 2000
	else:
		jump_height = 550
		speed = 10
	if Input.is_action_just_pressed("esc"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if Input.is_action_just_pressed("left_click"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


		

func _input(event):
	if event is InputEventMouseMotion:
		look_rot.y -= (event.relative.x * sensitivity)
		look_rot.x -= (event.relative.y * sensitivity)
		look_rot.x = clamp(look_rot.x, min_angle, max_angle)

func speed_check() -> void:
	prev_pos_x = position.x
	prev_pos_z = position.z
	await get_tree().create_timer(1.0).timeout
	player_speed_x = prev_pos_x - position.x
	player_speed_z = prev_pos_z - position.z
	print(player_speed_x, " ", player_speed_z)
