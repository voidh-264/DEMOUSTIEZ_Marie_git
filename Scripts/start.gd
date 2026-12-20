extends Button
#start the game when button is pressed
func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://DEMOUSTIEZ_Marie_project/Scenes/Level.tscn")
