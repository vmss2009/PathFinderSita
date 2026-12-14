extends Area2D

func _on_body_entered(body):
	if body is Hanuman:
		body.grow_back()
		$Message.show()
		await get_tree().create_timer(3.0).timeout
		$Message.hide()
