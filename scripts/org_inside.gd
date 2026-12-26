extends Node2D

var plrchestdialogue: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.trans_outro()
	$CanvasLayer/aether_dialogue_box.hide()
	$chest.hide()
		
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Globals.farmingtools == false and Globals.day == 1 and plrchestdialogue == false:
		plrchestdialogue = true #so that it doesnt trigger again
		$CanvasLayer/aether_dialogue_box.show()
		Globals.textbox = "What a strange chest"
		await Globals.wait_for_continue()
		Globals.textbox = "i have to investigate"
		await Globals.wait_for_continue()
		$CanvasLayer/aether_dialogue_box.hide()
		

	if Globals.day == 1 and Globals.farmingtools == false:
		$chest.show()
	else:
		$chest.hide()
		return
