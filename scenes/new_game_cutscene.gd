extends Node2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$some_time_later_scene/CanvasLayer.hide()
	$CanvasLayer/ui_scene/hotbar_under.hide()
	$CanvasLayer/ui_scene/money.show()
	$"slot_machine/3".hide()
	$"slot_machine/1".hide()
	$"slot_machine/4".hide()
	Globals.money = 5
	Globals.textbox = "one more."
	await Globals.wait_for_continue()
	Globals.textbox = "just one more spin."
	await Globals.wait_for_continue()
	Globals.textbox = "PLEASE PLEASE PLEASE PLEASE PLEASE PLEASEPLEASE PLEASE PLEASE PLEASE PLEASE PLEASE IM BEGING YOU"
	await Globals.wait_for_continue()
	$CanvasLayer/aether_dialogue_box.hide()
	Globals.money = 0
	await Globals.wait_for_continue()
	
	
	
	
	
	#TODO: ANIMATION + SOUND
	$VideoStreamPlayer.stop()
	$VideoStreamPlayer.hide()
	$CanvasLayer/aether_dialogue_box.show()
	
	#done first part
	
	# repetetive af but it works ig??
	Globals.textbox = ""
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
	$some_time_later_scene/CanvasLayer.show()
	$CanvasLayer/aether_dialogue_box/textbox_texture.hide()
	await Globals.wait(5)
	# TODO SWITCH TO ARRIVING AT ORPHANAGE
	$CanvasLayer/aether_dialogue_box/textbox_texture.show()
	$CanvasLayer/ui_scene.show()
	$some_time_later_scene/CanvasLayer.hide()
