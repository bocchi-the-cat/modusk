extends Control

func _ready() -> void:
	Globals.trans_outro()
	if Globals.bluespeed < 450:
		Globals.bluespeed = 450
	if Globals.bluespeed > 1500:
		Globals.bluespeed = 1500

func _input(event):
	if $yuri/targets.state == "menu":
		if event.is_action_pressed("ui_left") or event.is_action_pressed("move_left"):
			Globals.bluespeed -= 50
		if event.is_action_pressed("ui_right") or event.is_action_pressed("move_right"):
			Globals.bluespeed += 50
		if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_select"):
			$yuri/targets.state = "waiting"
			start_game()

func start_game():
	await Globals.trans_intro()
	$speed_border.hide()
	for child in get_tree().root.get_children():
		if child is ColorRect: # removes leftover black wipe from trans_intro
			child.queue_free()
	$yuri/targets.prepare_game()
	await Globals.trans_outro()
	await Globals.wait("2s")
	$yuri/targets.start_game()
