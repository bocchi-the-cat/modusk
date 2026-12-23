extends Label


# Called when the node enters the scene tree for the first time.
func _process(_delta: float) -> void:
	text = str(Globals.seeds[0])
