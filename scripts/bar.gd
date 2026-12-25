extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$canvas/kat_dialogue_box.hide()
	$canvas/aether_dialogue_box.hide()
	if Globals.firsttime == true: # intro dialogue
		$canvas/kat_dialogue_box.show()
		kat("Hmmm... You look too familiar to just be lost in this small town.")
		kat("I mean we don't get too many tourists, mostly just people travelling to further away")
		kat("But you still look familiar")
		kat("ANYWAYSSS not to scare you or anything but whats your name and have we met before?")
		aether("I... don't think so..? And my name's aether")
		kat("Well what would you like? A parfait? or would you be more interested in the... special stuff...")
		aether("What's the special stuff?")
		kat("Oh nothing, just seeds since the closest seeds shop is far away.")
		kat("They aren't free, youre gonna have to WIN THEM")
		aether("How? I mean-")
		kat("Shhhh. Listen, youre gonna have to beat the locals since seeds are only needed at the start of the season")
		kat("Unused seeds are used as a currency here")
		kat("SO PICK A SIDE AND GO FOR ITTTTT")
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
