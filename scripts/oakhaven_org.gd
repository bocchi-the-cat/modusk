extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$level3.visible = false
	$level2.visible = false


func _process(_delta: float) -> void:
	if Globals.level == 2:
		$level1.show()
		$level2.show()
		$level3.hide()
	elif Globals.level == 3:
		$level1.show()
		$level2.show()
		$level3.show()
	else:
		$level1.show()
		$level2.hide()
		$level3.hide()
