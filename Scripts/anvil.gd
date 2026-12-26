extends Area2D
class_name anvil_class
@export var anvilgravity: float = 200
#@onready var bonk_sound: AudioStreamPlayer = $"../Sounds/bonk_streamplayer"

#take one health off the character if anvil collides with the character and the health points is over 0
func _on_body_entered(body: Node2D) -> void:
	if body is Player and body.health>0 :
		print("anvil touched")
		body.take_damage()
#		bonk_sound.play()
		queue_free()
		visible = false
	if body is grounddeath:
		queue_free()

func _physics_process(delta: float) -> void:
	position.y += anvilgravity * delta
