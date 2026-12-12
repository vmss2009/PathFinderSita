extends CharacterBody2D

@export var speed:= 80.0
@export var health := 1
var direction := -1

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	velocity.x = direction * speed
	move_and_slide()
	
	if is_on_wall() or (is_on_floor() and not $FloorCheck.is_colliding()):
		direction *= -1
		$FloorCheck.position.x *= -1
		$Sprite2D.flip_h = not $Sprite2D.flip_h

func take_damage():
	health -= 1
	if health <= 0:
		queue_free()
		
func _on_hit_area_body_entered(body):
	if body is Hanuman:
		body.respawn()
