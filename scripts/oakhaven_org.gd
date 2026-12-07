extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$level3.hide()
	$level2.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globals.is_raining == true:
		$rain_scene.show()
	else:
		$rain_scene.hide()
