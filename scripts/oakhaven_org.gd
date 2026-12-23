extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$level3.visible = false
	$level2.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
