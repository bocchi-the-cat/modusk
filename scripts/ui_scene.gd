extends Control


func _process(_delta: float) -> void: # shouldve learnt how to use signals smh
	
	if Globals.farmingtools == true:
		$day_counter.show()
		$money.show()
		
	elif Globals.farmingtools == false: 
		$day_counter.hide()
		$money.hide()
		
