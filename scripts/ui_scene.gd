extends Control

func _ready() -> void:
	Globals.selectedseed = 0

func _process(_delta: float) -> void: # shouldve learnt how to use signals smh
	
	if Globals.farmingtools == true:
		$day_counter.show()
		$money.show()
		$layer_seeds.show()
		$holding.show()
		
		
	elif Globals.farmingtools == false: 
		$day_counter.hide()
		$money.hide()
		$layer_seeds.hide()
		$holding.hide()
		
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_down", false) and Globals.selectedseed < 4:
		Globals.selectedseed += 1
		$layer_seeds/selected_seed.position.y += 40.0
	elif event.is_action_pressed("ui_up", false) and Globals.selectedseed > 0:
		Globals.selectedseed -= 1
		$layer_seeds/selected_seed.position.y -= 40.0
