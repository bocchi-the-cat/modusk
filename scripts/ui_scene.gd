extends Control


func _process(_delta: float) -> void: # shouldve learnt how to use signals smh
	
	if farming_tools == false:
		$bucket_empty.hide() # initially hide all items untill obtained
		$bucket_filled.hide()
		$bucket_refill.hide()
		$bucket_amount.hide()
	elif farming_tools == true: 
		if Globals.bucket_fullness >0:
			$bucket_filled.show()
			$bucket_empty.hide()
			$bucket_refill.hide()
			
		else:
			$bucket_filled.hide()
			$bucket_empty.show()
			$bucket_refill.show()
	

var farming_tools: bool = false
