extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.trans_outro() #dont use await for set up time
	Globals.beeninbartoday = true
	Globals.barvisits += 1 
	$canvas/kat_dialogue_box.hide()
	$canvas/aether_dialogue_box.hide()
	$canvas/kat.show()
	$canvas/kat_intro.hide()
	$canvas/alcohols.show()
	$canvas/tabletop.show()
	$canvas/alcohols_intro.hide()
	$canvas/tabletop_intro.hide()
	$canvas/tutorial_border.show()
	$canvas/left_arrow.show()
	$canvas/right_arrow.show()
	$canvas/down_arrow.hide()
	$canvas/tutorial_border.hide()
	katsprite("neutral")
	if Globals.firsttime == true: # intro dialogue
		$canvas/alcohols.hide() 
		$canvas/tabletop.hide() #shows intro instead
		$canvas/alcohols_intro.show()
		$canvas/tabletop_intro.show()
		$canvas/left_arrow.hide()
		$canvas/right_arrow.hide()
		$canvas/kat_dialogue_box.show()
		$canvas/kat.hide()
		$canvas/kat_intro.show()
		katsprite("surprise")
		await kat("Hmmm... You look too familiar to just be lost in this small town.")
		await kat("I mean we don't get too many tourists, mostly just people travelling to further away")
		katsprite("laugh")
		await kat("But you still look familiar")
		katsprite("neutral")
		await kat("ANYWAYSSS not to scare you or anything but whats your name and have we met before?")
		katsprite("laugh")
		await aether("I... don't think so..? And my name's aether")
		katsprite("surprise")
		await kat("Well what would you like? A parfait? or would you be more interested in the... special stuff...")
		# https://mangadex.org/title/4684953a-6bbc-4c05-82d1-808ce77960ea/akumade-amai-watashi-no-kanojo
		await aether("What's the special stuff?")
		katsprite("laugh")
		await kat("Oh nothing, just seeds since the closest seeds shop is far away.")
		await kat("They aren't free, youre gonna have to win them.")
		await aether("How? I mean-")
		katsprite("angry")
		await kat("Shhhh. Listen, youre gonna have to beat the locals since seeds are only needed at the start of the season")
		await kat("Unused seeds are used as a currency here")
		katsprite("laugh")
		await kat("SO PICK A SIDE AND GO FOR ITTTTT")
		$canvas/alcohols.show() #this should be under *_intro
		$canvas/tabletop.show()
		$canvas/aether_dialogue_box.hide()
		$canvas/kat_dialogue_box.hide()
		$canvas/kat.show()
		for i in range(101): # dunno how to fix it being too soon without timing it using wait
			$canvas/alcohols_intro.modulate.a = 1.0 - (i / 100.0)
			$canvas/tabletop_intro.modulate.a = 1.0 - (i / 100.0)
			$canvas/kat_intro.modulate.a = 1.0 - (i / 100.0)
			await get_tree().create_timer(0.01).timeout
		$canvas/alcohols_intro.hide() 
		$canvas/tabletop_intro.hide() #shows intro instead
		$canvas/left_arrow.show()
		$canvas/right_arrow.show()
		Globals.firsttime = false
		return # FINISHED
	if Globals.barvisits == 4:
		Globals.firsttime = true #will not hurt to reuse variables
		$canvas/left_arrow.hide()
		$canvas/right_arrow.hide()
		await kat("You have been commimg quite freqently.")
		katsprite("surprise")
		await kat("Yet you still look familiar. Like I've seen you somewhere.")
		await aether("You're being really mistaken, I'm not getting any Dejavu.")
		katsprite("shy")
		await kat("Well we can still be friends anyways can we not?")
		katsprite("laugh")
		await aether("Yeah sure.")
		
		$canvas/aether_dialogue_box.hide()
		$canvas/kat_dialogue_box.hide()
		
		$canvas/tutorial_border.show()
		await Globals.wait_for_continue()
		$canvas/tutorial_border.hide()
		Globals.firsttime = false
		$canvas/down_arrow.show()
		$canvas/right_arrow.show()
		$canvas/left_arrow.show()
	if Globals.barvisits >= 4 and Globals.firsttime == false and Globals.katfriendshiplvl < 5:
		$canvas/down_arrow.show() 
	else:
		$canvas/down_arrow.hide()
		


func _process(_delta: float) -> void:
	pass #IDK THE DIFF BETWEEN PASS AND RETURN
			
func _input(event):
	if event.is_action_pressed("ui_left") or event.is_action_pressed("move_left"):
		if Globals.firsttime == false:
			await Globals.trans_intro()
			get_tree().call_deferred("change_scene_to_file", "res://scenes/bar_left_rythm_menu.tscn")
	if event.is_action_pressed("ui_right") or event.is_action_pressed("move_right"):
		if Globals.firsttime == false:
			print("im sorry its TODO") ## TODO
			return
	if event.is_action_pressed("ui_down") or event.is_action_pressed("move_down"):
		if Globals.barvisits >= 4 and Globals.firsttime == false and Globals.katfriendshiplvl < 5:
			await Globals.trans_intro()
			get_tree().call_deferred("change_scene_to_file", "res://scenes/bar_kat_friendship.tscn")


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
	
func katsprite(x):
	$canvas/kat.texture = load("res://assets/characters/kat/Kat_%s.png" % x.capitalize())
	$canvas/kat_intro.texture = load("res://assets/characters/kat/Kat_%s.png" % x.capitalize())
