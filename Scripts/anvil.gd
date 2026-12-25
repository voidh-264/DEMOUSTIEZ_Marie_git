extends Area2D

#take one health off the character if anvil collides with the character and the health points is over 0
func _on_body_entered(body: Node2D) -> void:
	if body is Player and body.health>0 :
		print("anvil touched")
		body.take_damage()
		queue_free()
		visible = false
