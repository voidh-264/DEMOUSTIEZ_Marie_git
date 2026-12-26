extends Area2D

#set value to add to score
var score: int = 1
#set sounds
@onready var pickup_sound: AudioStreamPlayer = $"../../Sounds/pickup_streamplayer"
#set the signal "add_to_score"
signal add_to_score (value: int)

#emit signal "add_to_score" and delete object when player collides with area
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		var hud = body.get_node("Camera2D/HUD")
		add_to_score.emit(score)
		hud.update_score(score)
		pickup_sound.play()
		queue_free()
		visible = false
