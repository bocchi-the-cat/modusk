extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$chest.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Globals.day == 1 and Globals.farmingtools == false:
		$chest.show()
	else:
		$chest.hide()
		return
