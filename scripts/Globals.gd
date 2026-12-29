extends Node

var tutorial: bool = true
var controller: bool = false

var money: int = 0
var textbox: String = ""
var day: int = 0
var farmingtools: bool = false

var level: int = 1
var levelprogress: int = 0

var cansell: bool = false #area detector in oakhaven
#			   plant, rarity
var holding = [-1, "rarity"]
var selectedseed: int = 0 


## bar
var beeninbartoday: bool = false
var barvisits: int = 0
var firsttime: bool = true

var firsttimeblue: bool = true # blue LEFT side
var bluetutorial: bool = false 
var bluediff: int = 0 # 1 easy - 2 normal - 3 hard
var bluespeed: int = 0 
var bluespeedselected: bool = false

var firsttimered: bool = true # red RIGHT side

## friendship
var katfriendshiplvl: int = 1 #1-5 = 5 events of friendship




var seeds = [3, 0, 0, 0, 0] #player starts with 3 carrot seeds
# -1 empty
# 0 carrot
# 1 corn
# 2 tomato
# 3 karfiol
# 4 wheat

# 6 rows   0  1  2  3  4  5
var l1p = [-1, -1, -1, -1, -1, -1] # Level 1 Plants
var l2p = [-1, -1, -1, -1, -1, -1] # Level 2 Plants
var l3p = [-1, -1, -1, -1, -1, -1] # Level 3 Plants

# growth starts at 0, 0-2 first texture, 3-4 second texture, 5+ third texture (aka, finished)
var l1g = [0, 0, 0, 0, 0, 0] # Level 1 Growth
var l2g = [0, 0, 0, 0, 0, 0] # Level 2 Growth
var l3g = [0, 0, 0, 0, 0, 0] # Level 3 Growth





func advance_day() -> void: # turbo shit code
	Globals.day +=1
	Globals.beeninbartoday = false
	
	for a in range(6): #loops to check if slot is filled
		if l1p[a] != -1:
			l1g[a] += 1

	for c in range(6): #loops to check if slot is filled
		if l2p[c] != -1:
			l2g[c] += 1

	for e in range(6): #loops to check if slot is filled
		if l3p[e] != -1:
			l3g[e] += 1

	if Globals.day == 0 or Globals.day == 2 or Globals.day == 3 or Globals.day == 5 or Globals.day == 7 or Globals.day == 11 or Globals.day == 13 or Globals.day == 17 or Globals.day == 19 or Globals.day == 23 or Globals.day == 29 or Globals.day == 31 or Globals.day == 37 or Globals.day == 41 or Globals.day == 43 or Globals.day == 47 or Globals.day == 53 or Globals.day == 59 or Globals.day == 61 or Globals.day == 67 or Globals.day == 71 or Globals.day == 73 or Globals.day == 79 or Globals.day == 83 or Globals.day == 89 or Globals.day == 97 or Globals.day == 101: # rain check
		for b in range(6):
			if l1p[b] != -1:
				if randi_range(1, 4) < 3: #75% chance to increase growth if raining
					l1g[b] += 1

		for d in range(6):
			if l2p[d] != -1:
				if randi_range(1, 4) < 3: #75% chance to increase growth if raining
					l2g[d] += 1

		for f in range(6):
			if l3p[f] != -1:
				if randi_range(1, 4) < 3: #75% chance to increase growth if raining
					l3g[f] += 1












func roll_verity() -> String:
	var roll = randi_range(1, 100)
	if roll <= 50:
		return "COMMON" # 50%
	elif roll <= 75:
		return "UNCOMMON" # 25%
	elif roll <= 90:
		return "RARE" # 15%
	elif roll <= 98:
		return "EPIC" # 8%
	else:
		return "LEGENDARY" # 2%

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
	while Input.is_action_pressed("ui_accept") or Input.is_action_pressed("ui_select"):
		await get_tree().process_frame

	while not (Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_select")):
		await get_tree().process_frame
		





func trans_intro():
	var rect = ColorRect.new()
	rect.color = Color.BLACK
	rect.size.y = get_viewport().get_visible_rect().size.y
	rect.position.x = get_viewport().get_visible_rect().size.x
	get_tree().root.add_child.call_deferred(rect)

	var tween = create_tween()
	tween.tween_property(rect, "size:x", get_viewport().get_visible_rect().size.x, 0.3)
	tween.parallel().tween_property(rect, "position:x", 0.0, 0.3)
	await tween.finished


func trans_outro():
	var layer = CanvasLayer.new()
	layer.layer = 100
	get_tree().root.add_child.call_deferred(layer)

	var rect = ColorRect.new()
	rect.color = Color.BLACK
	rect.size = get_viewport().get_visible_rect().size
	layer.add_child(rect)

	await Globals.wait("100ms")

	var tween = create_tween()
	tween.tween_property(rect, "size:x", 0.0, 0.3)
	await tween.finished

	layer.queue_free()











	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("cheats"):
		if Globals.firsttime == true:
			Globals.barvisits = 2
		elif Globals.firsttime == false:
			Globals.barvisits = 3 # to account for forced first time cutscene
		for i in range(Globals.seeds.size()): #gets size and repeats untill all filled
			Globals.seeds[i] += 3             # basically python!!
		print("lvl 1 plants") # only this layer is used for testing
		print(l1p)
		print("lvl 1 growth")
		print(l1g)
