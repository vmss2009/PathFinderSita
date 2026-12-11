class_name Hanuman
extends CharacterBody2D

@export var speed := 300.0

@export var jump_force := -600.0
var jumps_left := 2


func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jumps_left = 2
		
	if Input.is_action_just_pressed("jump") and jumps_left > 0:
		velocity.y = jump_force
		jumps_left = 1
		
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed
	if direction != 0:
		$Sprite2D.flip_h = direction < 0
	move_and_slide() 
