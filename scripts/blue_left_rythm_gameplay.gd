extends Node2D

var button_sheet = preload("res://assets/bargames/yuributtons.png")
var state = "menu"
var results = [0, 0] # hits, misses
var notes = [] # [sprite, lane]
var notes_left = 0
var spawn_timer = 0.0
var actions = ["yuri_red", "yuri_yellow", "yuri_blue", "yuri_violet"]
var seed_names = ["carrot", "corn", "tomato", "karfiol", "wheat"] # same order as Globals.seeds

func _process(delta: float) -> void:
	if Globals.bluespeed < 450:
		Globals.bluespeed = 450
	if Globals.bluespeed > 1500:
		Globals.bluespeed = 1500
	if state == "menu":
		$"../../speed_border/speed".text = str(Globals.bluespeed)
		spawn_timer -= delta
		if spawn_timer <= 0:
			spawn_note(randi_range(0, 3), true)
			spawn_timer = 0.35
	elif state == "playing":
		spawn_timer -= delta
		if spawn_timer <= 0 and notes_left > 0:
			spawn_note(randi_range(0, 3), false)
			notes_left -= 1
			spawn_timer = 0.65 / max(Globals.bluediff, 1) # more notes on screen for harder difficulty
		if notes_left == 0 and notes.size() == 0:
			finish_game()
	for note in notes.duplicate():
		var sprite = note[0]
		sprite.position.y += Globals.bluespeed * delta
		if state == "menu" and sprite.position.y > 554:
			notes.erase(note)
			sprite.queue_free()
		if state == "playing" and sprite.position.y > 694: # miss after the widest good window
			notes.erase(note)
			sprite.queue_free()
			results[1] += 1
			$"../../misses_label".text = "misses: " + str(results[1])
			$"../../feedback_label".text = "MISS"

func _input(event):
	if state == "playing":
		for i in range(4):
			if event.is_action_pressed(actions[i]):
				press_lane(i)
	elif state == "done" and (event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_select")):
		state = "leaving"
		await Globals.trans_intro()
		Globals.bluediff = 0 # so the difficulty resets
		get_tree().call_deferred("change_scene_to_file", "res://scenes/oakhaven_org.tscn")

func prepare_game():
	for note in notes:
		note[0].queue_free()
	notes.clear()
	reset_game()
	$"../../score_label".show()
	$"../../misses_label".show()
	$"../../feedback_label".text = "get ready..."

func start_game():
	$"../../feedback_label".text = ""
	state = "playing"

func spawn_note(lane, preview):
	var note = Sprite2D.new()
	note.texture = button_sheet
	note.region_enabled = true
	note.region_rect = Rect2(lane * 86, 0, 86, 29)
	if preview == true:
		note.position = Vector2(55 + 91 * lane, 162)
		add_child(note)
	else:
		note.position = Vector2(55 + 91 * lane, -30)
		get_parent().add_child(note)
	notes.append([note, lane])

func press_lane(lane):
	var target = get_child(lane)
	target.modulate = Color(1, 1, 1, 1)
	var flash = create_tween()
	flash.tween_property(target, "modulate", Color(1, 1, 1, 0.35), 0.2)
	var closest_note = null
	var closest_distance = 9999.0
	for note in notes:
		if note[1] == lane:
			var distance = abs(note[0].position.y - 524)
			if distance < closest_distance:
				closest_distance = distance
				closest_note = note
	var looseness = (Globals.bluespeed - 450) / 1050.0
	var perfect_window = 20 + 65 * looseness # looser at higher speeds
	var good_window = 40 + 120 * looseness
	if closest_note != null and closest_distance <= good_window:
		if closest_distance <= perfect_window:
			$"../../feedback_label".text = "PERFECT!"
		else:
			$"../../feedback_label".text = "GOOD"
		results[0] += 1
		$"../../score_label".text = "score: " + str(results[0])
		notes.erase(closest_note)
		closest_note[0].queue_free()

func reset_game():
	results = [0, 0]
	notes_left = 10 + Globals.bluediff * 10 # more notes on harder difficulties
	spawn_timer = 0.0
	$"../../score_label".text = "score: 0"
	$"../../misses_label".text = "misses: 0"
	$"../../feedback_label".text = ""
	$"../../result_label".text = ""

func finish_game():
	state = "done"
	var earned = int(results[0] * Globals.bluediff / 10.0) # 1 seed per 10 score x difficulty
	if Globals.katfriendshiplvl >= 5: # kats friendship
		earned *= 1.2
	var got = [0, 0, 0, 0, 0]
	for i in range(earned):
		var seed_type = randi_range(0, 4)
		Globals.seeds[seed_type] += 1 # give the seed to the player
		got[seed_type] += 1
	var seed_text = ""
	for i in range(got.size()):
		if got[i] > 0:
			seed_text += "\n" + seed_names[i] + " x" + str(got[i])
	$"../../feedback_label".text = "" # /n is new line
	$"../../result_label".text = "done!\nscore: " + str(results[0]) + "\nmisses: " + str(results[1]) + "\n\nseeds earned: " + str(earned) + seed_text + "\n\npress enter to continue"
