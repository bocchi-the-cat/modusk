extends Control




func _ready():
	await Globals.trans_outro()
	$backtomainmenu_button.grab_focus()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_select"):
			await Globals.trans_intro()
			get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
