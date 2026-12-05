extends Node


var money: int = -95
var textbox: String = ""

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout


func wait_for_continue() -> void:
	while not Input.is_action_just_pressed("ui_accept"):
		await get_tree().process_frame
