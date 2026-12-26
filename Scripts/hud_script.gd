extends CanvasLayer

#set score and it's initial value on ui
var score: int = 0

#references the containers for the hearts and score
@onready var label_score = $HBoxContainer2/LabelScore
@onready var heartLine = $HBoxContainer

#references the textures when having or losing heart
@export var heart_texture : Texture2D
@export var heart_damaged : Texture2D

#weirdly doesnt show it ? but referecnes the character script
@onready var character:Player = $"../.."

#iniate the score and hearts at the start of the scene
func _ready() -> void:
	update_score(0)
	checkHearths()

#chooses how to display the hearts dependent on the damage taken
func checkHearths() -> void :
	var healthToDisplay = character.currrenyHealth()
	var children = heartLine.get_children()

	for i in range(children.size()):
		if i < healthToDisplay:
			children[i].texture = heart_texture
		else:
			children[i].texture = heart_damaged

#add to on screen score when object is picked up
func update_score(pickup: int):
	score += pickup
	label_score.text = "Score : " + str(score)
