extends CharacterBody2D

var dir = "down"

func _ready():
	if has_node("../some_time_later_scene/CanvasLayer"):
		get_node("../some_time_later_scene/CanvasLayer").hide()

func _physics_process(_delta):
	var input = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input * 300.0
	move_and_slide()

	if input != Vector2.ZERO:
		if abs(input.x) > abs(input.y):
			dir = "right" if input.x > 0 else "left"
		else:
			dir = "down" if input.y > 0 else "up"
		$AnimatedSprite2D.play("walking_" + dir)
	else:
		$AnimatedSprite2D.play("idle_" + dir)













## INSIDE




func _on_door_trigger_body_entered_TO_OUTSIDE(body: Node2D) -> void: #exits the orphanage
	if body != self:
		return
	if Globals.tutorial == true and Globals.day == 0: #if player tries to exit b4 sleeping first
		get_parent().get_node("CanvasLayer/aether_dialogue_box").show()
		Globals.textbox = "Im tired, i need to sleep"
		await Globals.wait_for_continue()
		get_parent().get_node("CanvasLayer/aether_dialogue_box").hide()
		
	if Globals.tutorial == true and Globals.day == 1 and Globals.farmingtools == false: # if player tries to exit without obtaining farmingtools first
		get_parent().get_node("CanvasLayer/aether_dialogue_box").show()
		Globals.textbox = "I have to investigate the strange chest first"
		await Globals.wait_for_continue()
		get_parent().get_node("CanvasLayer/aether_dialogue_box").hide()
		
				
	if Globals.farmingtools == true:
		await Globals.trans_intro()
		get_tree().call_deferred("change_scene_to_file", "res://scenes/oakhaven_org.tscn")
		#player will spawn at spawn location, i dont know how to fix it if i dont wanna use a shitton of variable + i ahve better things to do



func _on_bed_trigger_body_entered(_body: Node2D) -> void: # shitcode, makes the player sleep
	if _body != self:
		return
	if not has_node("../some_time_later_scene/CanvasLayer") or not get_parent().has_node("CanvasModulate"):
		return
	if Globals.day == 1 and Globals.farmingtools == false: #softlock check 
		return
	get_parent().get_node("CanvasModulate").hide()
	get_node("../some_time_later_scene/CanvasLayer").show()
	await Globals.wait_for_continue()
	get_parent().get_node("CanvasModulate").show()
	get_node("../some_time_later_scene/CanvasLayer").hide()
	position.x -= 60.0 # 60px to left, just enough
	Globals.advance_day()




func _on_chest_farmingtools_trigger_body_entered(_body: Node2D) -> void: #when player touches the chest
	if _body != self:
		return
	if Globals.day == 1 and Globals.farmingtools == false:
		Globals.farmingtools = true
		get_parent().get_node("CanvasLayer/aether_dialogue_box").show()
		Globals.textbox = "These are planting tools we used to play with back then!"
		await Globals.wait_for_continue()
		Globals.textbox = "Hmmm. I could make money off of this and get more money!"
		await Globals.wait_for_continue()
		get_parent().get_node("CanvasLayer/aether_dialogue_box").hide()
		get_parent().get_node("chest").hide()





## OUTSIDE


func _on_sell_a_area_body_entered(body: Node2D) -> void:
	if body != self:
		return
	Globals.cansell = true

func _on_sell_a_area_body_exited(body: Node2D) -> void:
	if body != self:
		return
	Globals.cansell = false




func _on_door_trigger_body_entered_TO_ORG(body: Node2D) -> void: #enters the orphanage
	if body != self:
		return
	await Globals.trans_intro()
	get_tree().call_deferred("change_scene_to_file", "res://scenes/org_inside.tscn")


func _on_bar_trigger_body_entered(body: Node2D) -> void: # trigger to the bar
	if body != self:
		return
	if Globals.farmingtools == false:
		$"../CanvasLayer/aether_dialogue_box".show()
		Globals.textbox = "Its raining and im tired. Shouldn't wander around in the forest."
		await Globals.wait_for_continue()
		$"../CanvasLayer/aether_dialogue_box".hide()
		return
	if Globals.beeninbartoday == true:
		$"../CanvasLayer/aether_dialogue_box".show()
		Globals.textbox = "Tommorow... maybe..."
		await Globals.wait_for_continue()
		$"../CanvasLayer/aether_dialogue_box".hide()
		return
	await Globals.trans_intro()
	get_tree().call_deferred("change_scene_to_file", "res://scenes/bar.tscn")
