extends Area2D

func _on_body_entered(body):
	if body is Hanuman:
		body.spawn_point = global_position
		
