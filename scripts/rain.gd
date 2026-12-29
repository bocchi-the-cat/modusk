extends Node2D


func _process(_delta: float) -> void:
	if Globals.day == 0 or Globals.day == 2 or Globals.day == 3 or Globals.day == 5 or Globals.day == 7 or Globals.day == 11 or Globals.day == 13 or Globals.day == 17 or Globals.day == 19 or Globals.day == 23 or Globals.day == 29 or Globals.day == 31 or Globals.day == 37 or Globals.day == 41 or Globals.day == 43 or Globals.day == 47 or Globals.day == 53 or Globals.day == 59 or Globals.day == 61 or Globals.day == 67 or Globals.day == 71 or Globals.day == 73 or Globals.day == 79 or Globals.day == 83 or Globals.day == 89 or Globals.day == 97 or Globals.day == 101:
	# prime days 2 - 101 + 0. NOT INTEDED TO GO PAST DAY 101 (idk why you would want to play this shitty game that long
		$rain_particles.show()
		$rain_tint.show()
		$normal_tint.hide()
	else:
		$rain_particles.hide()
		$rain_tint.hide()
		$normal_tint.show()
