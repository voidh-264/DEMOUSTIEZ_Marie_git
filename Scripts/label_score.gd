extends Label
#set score and it's initial value
var score = 0

#add to on screen score when object is picked up
func _on_item_pickedup():
	#need to connect pick up's signal to score added -> if ?
	score +=1
	$Label_Score.text=str(score)
	print(score)
