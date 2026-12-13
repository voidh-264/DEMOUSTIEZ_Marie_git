extends Area2D
class_name character

#character movement speed
@export var speed = 100.0
@export var jump_fall = -100.0

func _ready() -> void:
	pass
#Movement direction influenced by inputs
func _physics_process(delta: float) -> void:
	var direction = Vector2.ZERO
	position += direction * delta
	if Input.is_action_pressed("move_right"):
		direction.x += 1.0
	if Input.is_action_pressed("move_left"):
		direction.x += -1.0
	if Input.is_action_just_pressed("jump"):
		direction.y += 1.0


#Encore à ajouter : Le jump
#	la collision avec les objets
#	la collision avec les plateformes
#	rajouter une boucle, un enum ou un signal
#	créer le niveau et les plateformes
