extends CharacterBody2D
#Set gravity and speed variables and exports them to inspector
@export var speed = 100
@export var gravity = 098

#Set character movement + physics
func _physics_process(delta):
	#Establish the movement left and right of the character in the x axis
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x = direction*speed
	move_and_slide()
	#set var gravity as control of the velocity in the y axis and clamps it to not go overboard
	velocity.y = clamp(velocity.y*gravity*delta, -098, 098)
	
