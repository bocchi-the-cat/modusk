extends Node


var money: int = 0
var textbox: String = ""
var day: int = 0
var farmingtools: bool = false
var level: int = 1







func roll_verity() -> String:
	var roll = randi_range(1, 100)
	if roll <= 50:
		return "common" # 50%
	elif roll <= 75:
		return "uncommon" # 25%
	elif roll <= 90:
		return "rare" # 15%
	elif roll <= 98:
		return "epic" # 8%
	else:
		return "legendary" # 2%

func wait(time: Variant) -> void:
	var seconds: float

	if time is String: #check for ms or s
		if time.ends_with("ms"):
			seconds = float(time.trim_suffix("ms")) / 1000.0
		elif time.ends_with("s"):
			seconds = float(time.trim_suffix("s"))
		else:
			push_error("Invalid time format. Use ms or s.")
			return
	else:
		seconds = float(time)

	await get_tree().create_timer(seconds).timeout


func wait_for_continue() -> void:
	while Input.is_action_pressed("ui_accept"):
		await get_tree().process_frame
		
	while not Input.is_action_just_pressed("ui_accept"):
		await get_tree().process_frame
		
