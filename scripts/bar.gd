extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.trans_outro() #dont use await for set up time
	$canvas/kat_dialogue_box.hide()
	$canvas/aether_dialogue_box.hide()
	$canvas/alcohols.show()
	$canvas/tabletop.show()
	$canvas/left_arrow.show()
	$canvas/right_arrow.show()
	if Globals.firsttime == true: # intro dialogue
		$canvas/alcohols.hide() 
		$canvas/tabletop.hide() #shows intro instead
		$canvas/alcohols_intro.show()
		$canvas/tabletop_intro.show()
		$canvas/left_arrow.hide()
		$canvas/right_arrow.hide()
		
		$canvas/kat_dialogue_box.show()
		await kat("Hmmm... You look too familiar to just be lost in this small town.")
		await kat("I mean we don't get too many tourists, mostly just people travelling to further away")
		await kat("But you still look familiar")
		await kat("ANYWAYSSS not to scare you or anything but whats your name and have we met before?")
		await aether("I... don't think so..? And my name's aether")
		await kat("Well what would you like? A parfait? or would you be more interested in the... special stuff...")
		await aether("What's the special stuff?")
		await kat("Oh nothing, just seeds since the closest seeds shop is far away.")
		await kat("They aren't free, youre gonna have to WIN THEM")
		await aether("How? I mean-")
		await kat("Shhhh. Listen, youre gonna have to beat the locals since seeds are only needed at the start of the season")
		await kat("Unused seeds are used as a currency here")
		await kat("SO PICK A SIDE AND GO FOR ITTTTT")
		$canvas/alcohols.show() #this should be under *_intro
		$canvas/tabletop.show()
		$canvas/aether_dialogue_box.hide()
		$canvas/kat_dialogue_box.hide()
		for i in range(101): # dunno how to fix it being too soon without timing it using wait
			$canvas/alcohols_intro.modulate.a = 1.0 - (i / 100.0)
			$canvas/tabletop_intro.modulate.a = 1.0 - (i / 100.0)
			await get_tree().create_timer(0.01).timeout
		$canvas/alcohols_intro.hide() 
		$canvas/tabletop_intro.hide() #shows intro instead
		$canvas/left_arrow.show()
		$canvas/right_arrow.show()
		Globals.firsttime = false
		return # FINISHED
	


func _process(_delta: float) -> void:
		if Globals.firsttime == false:
			return
			
func _input(event):
	if event.is_action_pressed("ui_left") or event.is_action_pressed("move_left"):
		if Globals.firsttime == false:
			await Globals.trans_intro()
			get_tree().call_deferred("change_scene_to_file", "res://scenes/bar_left_rythm_menu.tscn")
	if event.is_action_pressed("ui_right") or event.is_action_pressed("move_right"):
		if Globals.firsttime == false:
			print("im sorry its TODO") ## TODO
			return


func aether(x): #omg i shouldve done this a long time ago
	$canvas/kat_dialogue_box.hide()
	$canvas/aether_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
	
func kat(x):
	$canvas/aether_dialogue_box.hide()
	$canvas/kat_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
