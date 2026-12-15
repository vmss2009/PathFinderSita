extends Area2D

func _on_body_entered(body):
	if body is Hanuman:
		$Message.show()
		body.set_physics_process(false)
		body.anim_player.play("idle")
		await get_tree().create_timer(2.0).timeout
		$EndScreen/Box.show()

func _on_restart_button_pressed():
	get_tree().change_scene_to_file("res://scenes/start_screen.tscn")
