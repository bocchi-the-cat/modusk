extends Control

func _ready() -> void:
	Globals.trans_outro()
	$aether_dialogue_box.hide()
	$kat_dialogue_box.hide()
	$tutorial_border.hide()
	$diff_easy.hide()
	$diff_normal.hide()
	$diff_hard.hide()
	if Globals.firsttimeblue == true:
		await kat("It seems that you are confused. Am i right or am I right?")
		await aether("...")
		await aether("yes youre right...")
		await kat("Well that's fine! I mean not like I'm going to bully you... YET.")
		await aether("So how does it work?")
		await kat("It's really simple accually, just hit the notes when theyre in the yuri line.") 
		# yuri
		# jury
		for i in range(120): # 120 might fifx it
			$aether_dialogue_box.modulate.a = 1.0 - (i / 100.0)
			$kat_dialogue_box.modulate.a = 1.0 - (i / 100.0)
			await get_tree().create_timer(0.01).timeout
		$aether_dialogue_box.hide()
		$kat_dialogue_box.hide()
		$tutorial_border.show()
		Globals.firsttimeblue = false
		Globals.bluetutorial = true
	if Globals.firsttimeblue == false and Globals.bluetutorial == false: 
		#player already been here
		diff_selector()

func _input(event):
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_select"):
		if Globals.bluetutorial == true and Globals.bluetutorial == true:
			$tutorial_border.hide()
			Globals.firsttimeblue = false
			Globals.bluetutorial = false
			diff_selector()
	if event.is_action_pressed("ui_left") or event.is_action_pressed("move_left"): #sets to easy
		if Globals.firsttimeblue == false and Globals.bluetutorial == false and Globals.bluediff == 0:
			Globals.bluediff = 1
	elif event.is_action_pressed("ui_down") or event.is_action_pressed("move_down"): #sets to normal
			if Globals.firsttimeblue == false and Globals.bluetutorial == false and Globals.bluediff == 0:
				Globals.bluediff = 2
	elif event.is_action_pressed("ui_right") or event.is_action_pressed("move_right"): #sets to hard
			if Globals.firsttimeblue == false and Globals.bluetutorial == false and Globals.bluediff == 0:
				Globals.bluediff = 3
	
func _process(_delta: float) -> void:
	if Globals.bluediff != 0:
		await Globals.trans_intro()
		get_tree().call_deferred("change_scene_to_file", "res://scenes/blue_left_rythm_game.tscn")
	
	
	
	

func diff_selector():
	$tutorial_border.hide()
	$kat_dialogue_box.hide()
	$aether_dialogue_box.hide()
	$diff_easy.show()
	$diff_hard.show()
	$diff_normal.show()
	





func aether(x): #omg i shouldve done this a long time ago
	$kat_dialogue_box.hide()
	$aether_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
	
func kat(x):
	$aether_dialogue_box.hide()
	$kat_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
