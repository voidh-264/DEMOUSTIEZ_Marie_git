#movement notes : goal is for snake to always move, begins scene moving to the right and changes direction when arrow key pressed
extends Area2D
class_name snake_head
var direction_head : Vector2 = Vector2.RIGHT

#Movement direction influenced by inputs
func _physics_process(delta: float) -> void:

	if Input.is_action_just_pressed("ui_right"):
		direction_head += Vector2.RIGHT
	if Input.is_action_just_pressed("ui_left"):
		direction_head += Vector2.LEFT
	if Input.is_action_just_pressed("ui_up"):
		direction_head += Vector2.UP
	if Input.is_action_just_pressed("ui_down"):
		direction_head += Vector2.DOWN
	
