extends CharacterBody2D

var dir = "down"

func _ready():
	if has_node("../some_time_later_scene/CanvasLayer"):
		get_node("../some_time_later_scene/CanvasLayer").hide()

func _physics_process(_delta):
	var input = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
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


func _on_door_trigger_body_entered_TO_ORG(body: Node2D) -> void: #enters the orphanage
	if body != self:
		return
	get_tree().call_deferred("change_scene_to_file", "res://scenes/org_inside.tscn")


func _on_door_trigger_body_entered_TO_OUTSIDE(body: Node2D) -> void: #exits the orphanage
	if body != self:
		return
	get_tree().call_deferred("change_scene_to_file", "res://scenes/oakhaven_org.tscn")


func _on_bed_trigger_body_entered(body: Node2D) -> void: # shitcode, dont ever touch again
	if body != self:
		return
	if not has_node("../some_time_later_scene/CanvasLayer") or not get_parent().has_node("CanvasModulate"):
		return
	get_parent().get_node("CanvasModulate").hide()
	get_node("../some_time_later_scene/CanvasLayer").show()
	await Globals.wait_for_continue()
	get_parent().get_node("CanvasModulate").show()
	get_node("../some_time_later_scene/CanvasLayer").hide()
	position.x -= 60.0 # moves 60 pixels left
	Globals.day += 1
