#movement notes : goal is for snake to always move, begins scene moving to the right and changes direction when arrow key pressed
extends Area2D
class_name character
var direction : Vector2 = Vector2.RIGHT

#Movement direction influenced by inputs
func _physics_process(delta: float) -> void:

	if Input.is_action_just_pressed("ui_right"):
		direction += Vector2.RIGHT
	if Input.is_action_just_pressed("ui_left"):
		direction += Vector2.LEFT

	
