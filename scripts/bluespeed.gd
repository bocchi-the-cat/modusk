extends Label



func _process(delta: float) -> void:
	if Globals.bluespeed == 0:
		Globals.bluespeed = 10
	elif Globals.bluespeedselected == false:
		text = str(Globals.bluespeed)
	elif Globals.bluespeedselected == true:
		get_parent().get_parent().get_node("speed_border").hide()
