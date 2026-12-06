extends Control


func _process(_delta: float) -> void: # shouldve learnt how to use signals smh
	if farming_tools == false:
		$hotbar_under/bucket_empty.hide() # initially hide all items untill obtained
		$hotbar_under/bucket_filled.hide()
		$hotbar_under/hoe.hide() 
		
	if farming_tools == true: 
		if bucket_fullness >0:
			$hotbar_under/bucket_filled.show()
			$hotbar_under/bucket_empty.hide()
		else:
			$hotbar_under/bucket_filled.hide()
			$hotbar_under/bucket_empty.show()
	

var farming_tools: bool = false
var bucket_fullness: int = 0 # 0-5 water amount
