extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$level3.visible = false
	$level2.visible = false


func _process(_delta: float) -> void:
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
	if event.is_action_pressed("ui_select"):
		if Globals.farmingtools == false: # since player starts w 3 caarrot seeds we dont allow planting
			return
		if Globals.seeds[Globals.selectedseed] <= 0: #if seeds are more than 0
			return
		var cell = $level1.local_to_map($level1.to_local($player.global_position))
		var row = cell.y - 5
		if row < 0 or row > 5:
			return
		if cell.x == 19:   #lvl 1
			if $level1.visible == false or Globals.l1p[row] != -1:
				return
			Globals.l1p[row] = Globals.selectedseed
			Globals.l1g[row] = 0
		elif cell.x == 18: # lvl2
			if $level2.visible == false or Globals.l2p[row] != -1:
				return
			Globals.l2p[row] = Globals.selectedseed
			Globals.l2g[row] = 0
		elif cell.x == 17: #lvl 3
			if $level3.visible == false or Globals.l3p[row] != -1:
				return
			Globals.l3p[row] = Globals.selectedseed
			Globals.l3g[row] = 0
		else:
			return
		Globals.seeds[Globals.selectedseed] -= 1
		Globals.levelprogress += 1 # more progress
		if Globals.levelprogress >= 20:
			Globals.level = 3
		if Globals.levelprogress >= 10:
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
