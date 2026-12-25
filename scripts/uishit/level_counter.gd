extends Label

var numlvlneeded: int = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Globals.farmingtools == false:
		get_parent().get_parent().get_node("level").hide()
	elif Globals.farmingtools == true:
		get_parent().get_parent().get_node("level").show()
		if Globals.level == 3: # 20
			text = str("no more lvls")
			return
		elif Globals.level == 2: # 10
			numlvlneeded = 20
		elif Globals.level == 1:
			numlvlneeded = 10
		else:
			print("lvl counter broken")
			print(numlvlneeded)
			print(Globals.level)
			print(Globals.levelprogress)
		text = str(Globals.levelprogress) + "/" + str(numlvlneeded)
