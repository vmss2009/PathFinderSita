extends Area2D

@export_file("*.tscn") var next_scene: String = "res://scenes/ashok_vatika.tscn"

func _on_body_entered(body):
	if body is Hanuman:
		get_tree().change_scene_to_file.call_deferred(next_scene)
