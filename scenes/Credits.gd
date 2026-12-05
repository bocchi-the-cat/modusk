extends Control

func _on_backtomainmenu_button_pressed():
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")

func _ready():
	$VBoxContainer/backtomainmenu_button.grab_focus()
