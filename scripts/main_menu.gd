extends Control



func _ready():
	$VBoxContainer/new_game_button.grab_focus()


#hard coded buttons scene navigation
func _on_credits_button_pressed():
	get_tree().change_scene_to_file("res://scenes/Credits.tscn")

func _on_new_game_button_pressed():
	get_tree().change_scene_to_file("res://scenes/new_game_cutscene.tscn")
