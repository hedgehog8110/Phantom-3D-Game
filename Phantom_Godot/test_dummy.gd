extends CharacterBody3D

var gravity = 15

@onready var player = get_parent().get_node("Player")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta 
	




func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Sword":
		print(body.name)
		position.x -= 0.1
		
		
