extends Control

func _ready() -> void:
	Globals.trans_outro()
	
	
	
	
func _input(event):
	if event.is_action_pressed("ui_left"):
		if Globals.bluespeedselected == false:
			if Globals.bluespeed == 1:
				pass
			if not Globals.bluespeed == 1 and not Globals.bluespeed == 0:
				Globals.bluespeed -= 1

	if event.is_action_pressed("ui_right"):
		if Globals.bluespeedselected == false:
			if Globals.bluespeed != 0:
				Globals.bluespeed += 1
	
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_select"):
		if Globals.bluespeedselected == false and Globals.bluespeed != 0:
			await Globals.trans_intro()
			$speed_border.hide()
			await Globals.trans_outro()
			await Globals.wait("2s")
			#game starts here
