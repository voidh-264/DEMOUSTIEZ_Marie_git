extends Area2D
@onready var win_sound: AudioStreamPlayer = $"../Sounds/win_streamplayer"

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		win_sound.play()
		await win_sound.finished
		get_tree().change_scene_to_file("res://DEMOUSTIEZ_Marie_project/Scenes/Level_Won.tscn")
