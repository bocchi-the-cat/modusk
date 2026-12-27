extends Control

var selectedbutton: int = 1

func _ready():
	await Globals.trans_outro()
	$new_game_button.grab_focus()
	

func _process(_delta: float) -> void:
	if selectedbutton == 1:
		$new_game_button.grab_focus()
	else:
		$new_game_button.release_focus()
	if selectedbutton == 2:
		$credits_button.grab_focus()
	else:
		$credits_button.release_focus()
	if selectedbutton == 3:
		$controls.grab_focus()
	else:
		$controls.release_focus()


func _input(event) -> void:
	if event.is_action_pressed("detect_controller"): # every controller button lmao
		Globals.controller = false
	
	if event.is_action_pressed("ui_up") or event.is_action_pressed("move_up"):
		if selectedbutton == 1:
			pass
		else:
			selectedbutton -= 1
	
	if event.is_action_pressed("ui_down") or event.is_action_pressed("move_down"):
		if selectedbutton == 3:
			pass
		else:
			selectedbutton += 1
	
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_select"):
		if selectedbutton == 1:
			await Globals.trans_intro()
			get_tree().change_scene_to_file("res://scenes/new_game_cutscene.tscn")
		elif selectedbutton == 2:
			await Globals.trans_intro()
			get_tree().change_scene_to_file("res://scenes/Credits.tscn")
		elif selectedbutton == 3:
			await Globals.trans_intro()
			get_tree().change_scene_to_file("res://scenes/controls.tscn")
