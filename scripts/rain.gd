extends Node2D


func _process(_delta: float) -> void:
	if Globals.day == 0 or Globals.day == 2 or Globals.day == 3 or Globals.day == 5 or Globals.day == 7 or Globals.day == 11 or Globals.day == 13 or Globals.day == 17 or Globals.day == 19:
	# prime days 2-17 + 0. NOT INTEDED TO GO PAST DAY 20
		$GPUParticles2D.show()
		$CanvasModulate.show()
	else:
		$GPUParticles2D.hide()
		$CanvasModulate.hide()
