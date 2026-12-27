extends Node2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.trans_outro()
	if Globals.controller == true:
		$controller_A.show()
		$keyboard_E.hide()
	else:
		$controller_A.hide()
		$keyboard_E.show()
	$some_time_later_scene/CanvasLayer/press_to_continue.hide() #hide individually to trigger a bit later
	$some_time_later_scene/CanvasLayer.hide()
	$CanvasLayer/ui_scene/money.show()
	$"slot_machine/3".hide() #haha PI numbers im so funny
	$"slot_machine/1".hide() #420 is too old
	$"slot_machine/4".hide() #67 and 69 is a 2 digit
	Globals.money = 5
	Globals.textbox = "..." #really funny fix in case it loves to skip dialogue
	await Globals.wait_for_continue()
	Globals.textbox = "one more."
	await Globals.wait_for_continue()
	Globals.textbox = "just one more spin."
	await Globals.wait_for_continue()
	Globals.textbox = "PLEASE PLEASE PLEASE PLEASE PLEASE PLEASEPLEASE PLEASE PLEASE PLEASE PLEASE PLEASE IM BEGING YOU"
	await Globals.wait_for_continue()
	$CanvasLayer/aether_dialogue_box.hide()
	Globals.money = 0
	await roll(3)
	await Globals.wait_for_continue()
	await roll(1)
	await Globals.wait_for_continue()
	await roll(4)
	await Globals.wait_for_continue()
	
	
	#TODO: ANIMATION + SOUND

	$CanvasLayer/aether_dialogue_box.show()
	
	#done first part
	
	# repetetive af but it works ig??
	Globals.textbox = "..."
	await Globals.wait_for_continue()
	Globals.textbox = "i..."
	await Globals.wait_for_continue()
	Globals.textbox = "I don't have any more money..."
	await Globals.wait_for_continue()
	Globals.textbox = "I guess my last chance is trying to get some money?"
	await Globals.wait_for_continue()
	Globals.textbox = "..."
	await Globals.wait_for_continue()
	Globals.textbox = "Where do I stay now? What do i do now? What am i even doing? What's wrong with me?"
	await Globals.wait_for_continue()
	Globals.textbox = "I think the orphanage i grew up in still exists, it's not like THAT old"
	await Globals.wait_for_continue()
	Globals.textbox = "Not like i have any relatives since I'm an orphan... basically since I was born."
	await Globals.wait_for_continue()
	Globals.textbox = "Plus its kinda hidden I don't think anyone would notice nor be bothered."
	await Globals.wait_for_continue()
	$CanvasLayer/ui_scene.hide()
	$CanvasLayer/aether_dialogue_box/textbox_texture.hide()
	$slot_machine.hide()
	Globals.textbox = ("")
	
	$some_time_later_scene/CanvasLayer.show()
	await Globals.wait("1s")
	$some_time_later_scene/CanvasLayer/press_to_continue.show()
	await Globals.wait_for_continue()
	await Globals.trans_intro()
	get_tree().change_scene_to_file("res://scenes/oakhaven_org.tscn")
















func roll(variable):
	$slot_machine/start_audio.play()
	await Globals.wait("400ms") #lenght of start.mp3 is 337ms
	$slot_machine/start_audio/roll_audio.play() #loops
	await Globals.wait("400ms") #leght of roll.mp3 is 402ms
	await Globals.wait_for_continue() #this is so it lets it roll at least one time 
	$slot_machine/start_audio/roll_audio.stop()
	await Globals.wait("200ms")
	$slot_machine/start_audio/roll_audio/end_audio.play()
	await Globals.wait("200ms") #lenght of end.mp3 is 337ms LEET
	$slot_machine.get_node(str(variable)).show()
	
