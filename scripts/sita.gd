extends Area2D

func _on_body_entered(body):
	if body is Hanuman:
		$Message.show()
		body.set_physics_process(false)
		
