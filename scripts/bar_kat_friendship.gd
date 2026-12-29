extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.trans_outro()
	kat("neutral")

# very beautiful code
func _process(_delta: float) -> void:
	if Globals.katfriendshiplvl == 0:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 1:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 2:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 3:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16_dark.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 4:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16_dark.png")
	elif Globals.katfriendshiplvl == 5:
		$ui/heart1.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart2.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart3.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart4.texture = load("res://assets/friendship/heart16x16.png")
		$ui/heart5.texture = load("res://assets/friendship/heart16x16.png")
	else:
		print("error") #lwk idk why im adding these
		print("unidentifiedKATheartlevel")
		print(Globals.katfriendshiplvl)



func aether(x):
	$/kat_dialogue_box.hide()
	$/aether_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
	
func kat(x):
	$ui/aether_dialogue_box.hide()
	$ui/kat_dialogue_box.show()
	Globals.textbox = x
	await Globals.wait_for_continue()
	
func katsprite(x):
	$bar/kat.texture = load("res://assets/characters/kat/Kat_%s.png" % x.capitalize())
