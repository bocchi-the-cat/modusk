extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$canvas/kat_dialogue_box.hide()
	$canvas/aether_dialogue_box.hide()
	if Globals.firsttime == true: # intro dialogue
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
		Globals.firsttime = false
	


func _process(_delta: float) -> void:
		if Globals.firsttime == false:
			return


func aether(x): #omg i shouldve done this a long time ago
	$canvas/kat_dialogue_box.hide()
	$canvas/aether_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
	
func kat(x):
	$canvas/kat_dialogue_box.show()
	$canvas/aether_dialogue_box.hide()
	Globals.textbox = x
	await Globals.wait_for_continue()
