class_name Hanuman
extends CharacterBody2D

@export var speed := 300.0
@onready var anim_player: AnimatedSprite2D = $AnimationPlayer2D
@export var jump_force := -600.0
var jumps_left := 2
var spawn_point: Vector2
var is_attacking: bool = false
@export var can_shrink := true

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jumps_left = 2
		
	if Input.is_action_just_pressed("jump") and jumps_left > 0:
		velocity.y = jump_force
		jumps_left -= 1
		anim_player.stop()
		
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed
	if direction != 0:
		anim_player.flip_h = direction < 0
		$Gada.position.x = 70 * sign(direction)
		$Gada.rotation_degrees = 70 * sign(direction)
		
	if Input.is_action_just_pressed("attack") and not is_attacking:
		attack()
	
	if Input.is_action_just_pressed("shrink") and can_shrink:
		scale = Vector2(0.3,0.3)
	move_and_slide()
	update_animations(direction)
	
func _ready():
	spawn_point = global_position
	
func respawn():
	global_position = spawn_point
	velocity = Vector2.ZERO	
	scale = Vector2.ONE
	can_shrink = true

func attack():
	is_attacking = true
	$Gada.show()
	for body in $Gada.get_overlapping_bodies():
		if body.has_method("take_damage"):
			body.take_damage(global_position.x)
	await get_tree().create_timer(0.2).timeout
	$Gada.hide()
	is_attacking = false

func grow_back():
	can_shrink = false
	if scale.x < 1.0:
		scale = Vector2.ONE
		global_position.y -= 45
		
func update_animations(direction: float):
	if is_attacking:
		return
	if not is_on_floor():
		anim_player.play("jump")
	elif direction != 0: 
		anim_player.play("run")
	else:
		anim_player.play("idle")
