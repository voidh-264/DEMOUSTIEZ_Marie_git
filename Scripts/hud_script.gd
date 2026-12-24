extends CanvasLayer

#set score and it's initial value on ui
var score: int = 0
@onready var label_score = $HBoxContainer2/LabelScore
@onready var heartLine = $HBoxContainer

@export var heart_texture : Texture2D
@export var heart_damaged : Texture2D

@onready var character:Player = $"../.."

func _ready() -> void:
	update_score(0)
	checkHearths()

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
	label_score.text = "Score:" + str(score)
