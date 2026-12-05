extends Node2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/ui_scene/hotbar_under.hide()
	$CanvasLayer/ui_scene/money.show()
	$VideoStreamPlayer.hide()
	$VideoStreamPlayer.stop()
	Globals.money = 5
	Globals.textbox = "one more."
	await Globals.wait_for_continue()
	Globals.textbox = "just one more spin."
	await Globals.wait_for_continue()
	Globals.textbox = "PLEASE PLEASE PLEASE PLEASE PLEASE PLEASEPLEASE PLEASE PLEASE PLEASE PLEASE PLEASE IM BEGING YOU"
	await Globals.wait_for_continue()
	$CanvasLayer/aether_dialogue_box.hide()
	$VideoStreamPlayer.show()
	$VideoStreamPlayer.play()
	Globals.money = 0
	await Globals.wait(14)
	$VideoStreamPlayer.stop()
	$VideoStreamPlayer.hide()
	$aether_dialogue_box.show()
	
	#done first part and video
	
	Globals.textbox = ""
	await Globals.wait_for_continue()
	Globals.textbox = "i..."
	await Globals.wait_for_continue()
	Globals.textbox = "I don't have any more money..."
	
	
