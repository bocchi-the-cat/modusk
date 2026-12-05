extends Label



func _process(_delta: float) -> void: #too much for a simple game to use signals tbh
	text = str(Globals.money)
