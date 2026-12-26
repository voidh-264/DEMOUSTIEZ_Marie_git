extends CharacterBody2D

#gives a class to the node to be able to call it in other scripts
class_name Player

#call the sprite in the code
@onready var sprite = $Sprite2D

#gives health
var health : int = 3
#Set gravity and speed variables and exports them to inspector
@export var speed = 100
@export var gravity = 098

#enum of player state (i'm not sure it's how i'm supposed to do it... ?
enum CharacterActions {
	Still,
	Walking,
	Jumping 
}
var current_action = CharacterActions.Still
func change_action(new_action : CharacterActions):
	if current_action != new_action:
		current_action = new_action
		print(CharacterActions.keys()[current_action])

#set sounds
@onready var death_sound: AudioStreamPlayer = $"../Sounds/death_streamplayer"
@onready var bonk_sound: AudioStreamPlayer = $"../Sounds/bonk_streamplayer"

#Set character movement + physics
func _physics_process(delta):
	#Establish character inputs
	var direction = Input.get_axis("move_left", "move_right")
	
	#character jumps when pressed space
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -1000
	
	#character flips depending on direction
	if direction != 0:
		sprite.flip_h = direction == -1

	#character character movement (goes towards direction with set speed)
	velocity.x = direction*speed
	
	#checks character state
	if not is_on_floor():
		change_action(CharacterActions.Jumping)
	elif velocity.x != 0:
		change_action(CharacterActions.Walking)
	else:
		change_action(CharacterActions.Still)
	
	#set var gravity as control of the velocity in the y axis and clamps it to not go overboard
	velocity.y = clamp(velocity.y+gravity*delta, -098, 098)
	move_and_slide()

#Set character damage system & update hud
func take_damage():
	if health>0 :
		health-=1
		bonk_sound.play()
		get_node("Camera2D/HUD").checkHearths()
	if health<=0:
		death_sound.play()
		print("you died !")
		set_physics_process(false)
		await death_sound.finished
		get_tree().reload_current_scene()
	

#checks current if the character is alive and checks the current health value
func isAlive() -> bool :
	return health>0
func currrenyHealth() :
	return health
