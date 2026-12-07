extends CharacterBody2D

var dir = "down"

func _physics_process(_delta):
	var input = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input * 250.0
	move_and_slide()

	if input != Vector2.ZERO:
		if abs(input.x) > abs(input.y):
			dir = "right" if input.x > 0 else "left"
		else:
			dir = "down" if input.y > 0 else "up"
		$AnimatedSprite2D.play("walking_" + dir)
	else:
		$AnimatedSprite2D.play("idle_" + dir)
