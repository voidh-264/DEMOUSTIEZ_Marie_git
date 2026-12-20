extends Area2D

#set value to add to score
@export var value_of_pickup: int = 1

#set the signal "add_to_score"
signal add_to_score

#emit signal "add_to_score" and delete object when player collides with area
func _on_body_entered(body: Node2D) -> void:
	add_to_score.emit(value_of_pickup)
	
	await add_to_score
	queue_free()
	visible = false
