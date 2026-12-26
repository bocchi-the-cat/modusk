extends Control

func _on_backtomainmenu_button_pressed():
	await Globals.trans_intro()
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")

func _ready():
	await Globals.trans_outro()
	$VBoxContainer/backtomainmenu_button.grab_focus()
