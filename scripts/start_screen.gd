extends Node2D

func _on_start_button_pressed():
	$StartButton.hide()
	$AnimationPlayer.play("leap")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://scenes/ocean_level.tscn")
