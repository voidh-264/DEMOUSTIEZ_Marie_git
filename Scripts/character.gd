extends CharacterBody2D
#Set gravity and speed variables and exports them to inspector
@export var speed = 100
@export var gravity = 098

@onready var sprite = $Sprite2D

#Set character movement + physics
func _physics_process(delta):
	#Establish character input
	var direction = Input.get_axis("move_left", "move_right")
	
	#character flips depending on direction
	if direction != 0:
		sprite.flip_h = direction == -1
	
	#character character movement (goes towards direction with set speed)
	velocity.x = direction*speed
	
	#set var gravity as control of the velocity in the y axis and clamps it to not go overboard
	velocity.y = clamp(velocity.y*gravity*delta, -098, 098)
	move_and_slide()
