class_name Hanuman
extends CharacterBody2D

@export var speed := 300.0

@export var jump_force := -600.0
var jumps_left := 2
var spawn_point: Vector2

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jumps_left = 2
		
	if Input.is_action_just_pressed("jump") and jumps_left > 0:
		velocity.y = jump_force
		jumps_left -= 1
		
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed
	if direction != 0:
		$Sprite2D.flip_h = direction < 0
		$Gada.position.x = 70 * sign(direction)
		
	if Input.is_action_just_pressed("attack"):
		attack()
	move_and_slide() 
	
func _ready():
	spawn_point = global_position
	
func respawn():
	global_position = spawn_point
	velocity = Vector2.ZERO

func attack():
	$Gada.show()
	for body in $Gada.get_overlapping_bodies():
		if body.has_method("take_damage"):
			body.take_damage()
	await get_tree().create_timer(0.2).timeout
	$Gada.hide()
	
			
		
	
