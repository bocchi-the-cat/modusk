extends Node2D

var price: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.trans_outro()
	if Globals.controller == true:
		$keyboard_W.hide()
		$controller_ls.show()
	else:
		$keyboard_W.show()
		$controller_ls.hide()
	$CanvasLayer/aether_dialogue_box.hide()
	if Globals.tutorial == true and Globals.day == 0:
		$CanvasLayer/aether_dialogue_box.show()
		Globals.textbox = "I haven't been here in ages!"
		await Globals.wait_for_continue()
		
		Globals.textbox = "Well it's been a long time but its raining i should go inside."
		await Globals.wait_for_continue()
		$CanvasLayer/aether_dialogue_box.hide()
	if Globals.tutorial == true and Globals.day == 1:
		$CanvasLayer/aether_dialogue_box.show()
		Globals.textbox = "The boxes near the orphanage are used to make compost."
		await Globals.wait_for_continue()
		Globals.textbox = "Thats were ill be able to put plants and get money from them."
		await Globals.wait_for_continue()
		$CanvasLayer/aether_dialogue_box.hide()

func _process(_delta: float) -> void:
	if Globals.tutorial == true and Globals.day == 1 and Globals.seeds[0] == 0:
		Globals.tutorial = false
		$CanvasLayer/aether_dialogue_box.show()
		Globals.textbox = "I don't think there are more seeds..."
		await Globals.wait_for_continue()
		Globals.textbox = "Althooo the bar we used to have Kofola at might be still be open, Oakwood is a farming village after all"
		await Globals.wait_for_continue()
		$CanvasLayer/aether_dialogue_box.hide()
	
	if Globals.level == 2:
		$level1.show()
		$level2.show()
		$level3.hide()
	elif Globals.level == 3:
		$level1.show()
		$level2.show()
		$level3.show()
	else:
		$level1.show()
		$level2.hide()
		$level3.hide()
	update_lvl_plants($level1, Globals.l1p, Globals.l1g, 19)
	update_lvl_plants($level2, Globals.l2p, Globals.l2g, 18)
	update_lvl_plants($level3, Globals.l3p, Globals.l3g, 17)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_select") or event.is_action_pressed("ui_accept"):
		if Globals.farmingtools == false: # since player starts w 3 caarrot seeds we dont allow planting
			return
		if Globals.cansell == true and Globals.holding[0] != -1: # check fif player is in sell area and is holding a plant
			if Globals.holding[0] == 0: #item check
				price = 10 # carrot
			elif Globals.holding[0] == 1:
				price = 12 #corn
			elif Globals.holding[0] == 2:
				price = 14 #tomato
			elif Globals.holding[0] == 3:
				price = 16
			elif Globals.holding[0] == 4:
				price = 18
			else:
				print("error eval item sell")
				print(Globals.holding)
				print(price)
				return
				
			
			# rarity check
			if Globals.holding[1] == "COMMON":
				price = price*1
				Globals.money += int(price)
			elif Globals.holding[1] == "UNCOMMON":
				price = price*1.5
				Globals.money += int(price)
			elif Globals.holding[1] == "RARE":
				price = price*2.5
				Globals.money += int(price)
			elif Globals.holding[1] == "EPIC":
				price = price*5
				Globals.money += int(price)
			elif Globals.holding[1] == "LEGENDARY":
				price = price*12
				Globals.money += int(price)
			else:
				print("error eval rarity sell")
				print(Globals.holding)
				print(price)
				return
			Globals.holding[0] = -1 #resets inventory
			Globals.holding[1] = "rarity"
			return
		
		var cell = $level1.local_to_map($level1.to_local($player.global_position))
		var row = cell.y - 5
		if row < 0 or row > 5:
			return
		var plants = Globals.l1p
		var growth = Globals.l1g
		if cell.x == 19:   #lvl 1
			plants = Globals.l1p
			growth = Globals.l1g
			if $level1.visible == false:
				return
		elif cell.x == 18: # lvl2
			plants = Globals.l2p
			growth = Globals.l2g
			if $level2.visible == false:
				return
		elif cell.x == 17: #lvl 3
			plants = Globals.l3p
			growth = Globals.l3g
			if $level3.visible == false:
				return
		else:
			return
		if plants[row] != -1: # already planted, try to pick it up
			if growth[row] >= 5 and Globals.holding[0] == -1: # fully grown and not holding anything
				Globals.holding[0] = plants[row]
				Globals.holding[1] = Globals.roll_verity()
				plants[row] = -1
				growth[row] = 0
			return
		if Globals.seeds[Globals.selectedseed] <= 0: #if seeds are more than 0
			return
		plants[row] = Globals.selectedseed
		growth[row] = 0
		Globals.seeds[Globals.selectedseed] -= 1
		Globals.levelprogress += 1 # more progress
		if Globals.levelprogress >= 20:
			Globals.level = 3
		elif Globals.levelprogress >= 10:
			Globals.level = 2
			


#this code is skidded im sorry


func update_lvl_plants(tilemap: TileMapLayer, plants: Array, growth: Array, x: int) -> void:
	for a in range(6):
		if plants[a] == -1:
			tilemap.get_node("crops").erase_cell(Vector2i(x, a + 5))
		else:
			var texture_column = 0
			if growth[a] >= 3:
				texture_column = 1
			if growth[a] >= 5:
				texture_column = 2
			tilemap.get_node("crops").set_cell(Vector2i(x, a + 5), 0, Vector2i(texture_column, plants[a]))
