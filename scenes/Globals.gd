extends Node


var money: int = NAN
var textbox: String = ""

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout


func wait_for_continue() -> void:
	while Input.is_action_pressed("ui_accept"):
		await get_tree().process_frame
		
	while not Input.is_action_just_pressed("ui_accept"):
		await get_tree().process_frame
