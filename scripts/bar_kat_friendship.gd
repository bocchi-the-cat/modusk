extends Node2D

# yansim code be like
# the name "kat" is inspired from gravity rush, my love the Psvita
# https://gravityrush.fandom.com/wiki/Kat

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.trans_outro()
	katsprite("neutral")
	updatehearts()
	$ui/aether_dialogue_box.hide()
	$ui/kat_dialogue_box.hide()
	$bar/kat.show()
	$bar/alcohols_intro.show()
	$bar/tabletop_intro.show()
	$sucess.hide()
	if Globals.katfriendshiplvl == 0:
		katsprite("neutral")
		await kat("Oh, you wanna talk or order?")
		await aether("i keep loosing against the grandmas ")
		katsprite("laugh")
		await kat("HAHA yeah they do that. Grandma Kiosk over there has been hitting every note since this bar was opened.")
		await aether("I swear she's cheating.")
		katsprite("smile")
		await kat("Who knows? Maybe she is, maybe she isn't")
		await aether("I do not panic.")
		katsprite("laugh")
		await kat("Last time I saw you play you sucked at it.")
		await aether("Lets not talk about that...")
		katsprite("neutral")
		await kat("So aether, where are you staying? Not like a hotel would've ever been built here.")
		await aether("...I have a place.")
		katsprite("surprise")
		await kat("You sound like a wierdo with that pause.")
		await aether("Let's just say t's a place.")
		katsprite("smile")
		await kat("If you say so.")
		$ui/aether_dialogue_box.hide()
		$ui/kat_dialogue_box.hide()
	elif Globals.katfriendshiplvl == 1:
		katsprite("smile")
		await kat("Now sit. I made a parfait and you're testing it.")
		await aether("I don't have money for that.")
		katsprite("angry")
		await kat("Did I say anything about money??")
		await aether("Insanely sweet.")
		katsprite("neutral")
		await kat("oops.")
		await aether("Where did you learn to make deserrts?")
		katsprite("neutral")
		await kat("Here. In this bar, we also sell deserrts here. If you would've look at the menu just one time...")
		katsprite("neutral")
		await aether("I mean where did you get the passion to creaate your own?")
		katsprite("shy")
		await kat("I don't remember their face that well. Kinda dumb right?")
		$ui/aether_dialogue_box.hide()
		$ui/kat_dialogue_box.hide()
	elif Globals.katfriendshiplvl == 2:
		katsprite("neutral")
		await kat("You look like you haven't slept.")
		await aether("I had a weird dream.")
		katsprite("surprise")
		await kat("Weird how? Like raning tacos?") # ITS RAINING TACOS!!!
		# https://www.youtube.com/watch?v=npjF032TDDQ
		await aether("I don't remember anymore i forgot.")
		katsprite("neutral")
		await kat("aww shucks.")
		await kat("I mean i didn't go to sleep since i had a overnight shift yk.")
		katsprite("shy")
		await kat("Huh.")
		await aether("What?")
		katsprite("neutral")
		await kat("Nothing. Im just waiting till i can go switch and go to sleep.")
		katsprite("smile")
		await aether("You should-")
		await kat("How is it outside?")
		await aether("You're changing the subject.")
		katsprite("laugh")
		await kat("noo i would never...")
		$ui/aether_dialogue_box.hide()
		$ui/kat_dialogue_box.hide()
	elif Globals.katfriendshiplvl == 3:
		katsprite("neutral")
		await kat("Can i ask you something weird?")
		await aether("You usually don't ask first.")
		katsprite("shy")
		await kat("The abandoned orphanage in the forest. Have you ever been there?")
		await aether("...why?")
		katsprite("neutral")
		await kat("Because i grew up there. And theres a kid i keep remembering.")
		await aether("No i didn't even know there was a orphanage")
		katsprite("surprise")
		await kat("You sound suspicius- but well, whatever.")
		await aether("Are you suspecting me?? A customer of yours??")
		katsprite("cry")
		await kat("Im sorry, i just- you look still look familiar.")
		await kat("whatever. forget it.")
		katsprite("smile")
		$ui/aether_dialogue_box.hide()
		$ui/kat_dialogue_box.hide()
	elif Globals.katfriendshiplvl == 4:
		katsprite("neutral")
		await kat("The bar is supposed to be locked.. It's the holidays-")
		await aether("Oh it was unlocked im sorry i'll-")
		katsprite("surprise")
		await kat("No- I mean you can stay-")
		await kat("I'm just cleaning up")
		katsprite("shy")
		await kat("Can i be annoying for a sec?")
		await aether("I don't mind.")
		katsprite("neutral")
		await kat("Everyone who comes here leaves.")
		katsprite("neutral")
		await aether("isn't that i don't know, normal?")
		await kat("ughhhhh I don't even know what im saying anymore...")
		await kat("im sorryyyyyyyyyyyyyyyyyy")
		$ui/aether_dialogue_box.hide()
		$ui/kat_dialogue_box.hide()
	Globals. katfriendshiplvl +=1
	updatehearts() ## TODO: currently serves no function. :(
	$sucess.show()
	await Globals.wait_for_continue()
	await Globals.trans_intro()
	get_tree().call_deferred("change_scene_to_file", "res://scenes/oakhaven_org.tscn")
		
		
func _process(_delta: float) -> void: 
	pass




func aether(x):
	$ui/kat_dialogue_box.hide()
	$ui/aether_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
	
func kat(x):
	$ui/aether_dialogue_box.hide()
	$ui/kat_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
	
func katsprite(x):
	$bar/kat.texture = load("res://assets/characters/kat/Kat_%s.png" % x.capitalize())


func updatehearts():
	if Globals.katfriendshiplvl == 0:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 1:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 2:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 3:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 4:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 5:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16.png")
	else:
		print("error") #lwk idk why im adding these
		print("unidentifiedKATheartlevel")
		print(Globals.katfriendshiplvl)
	
