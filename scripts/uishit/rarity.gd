extends Label

func _ready() -> void:
		get_parent().get_node("carrot").hide()
		get_parent().get_node("corn").hide()
		get_parent().get_node("tomato").hide()
		get_parent().get_node("karfiol").hide()
		get_parent().get_node("wheat").hide()
		get_parent().get_node("rarity").hide()


# yeh i dont konw what im doing
func _process(_delta: float) -> void:
	if Globals.holding[0] == -1: # if not holding anything
		get_parent().get_node("carrot").hide()
		get_parent().get_node("corn").hide()
		get_parent().get_node("tomato").hide()
		get_parent().get_node("karfiol").hide()
		get_parent().get_node("wheat").hide()
		get_parent().get_node("rarity").hide()
		return
	if Globals.holding[0] == 0: # if holding carrot
		get_parent().get_node("carrot").show()
		get_parent().get_node("corn").hide()
		get_parent().get_node("tomato").hide()
		get_parent().get_node("karfiol").hide()
		get_parent().get_node("wheat").hide()
		get_parent().get_node("rarity").show()
	if Globals.holding[0] == 1: # if holding corn
		get_parent().get_node("carrot").hide()
		get_parent().get_node("corn").show()
		get_parent().get_node("tomato").hide()
		get_parent().get_node("karfiol").hide()
		get_parent().get_node("wheat").hide()
		get_parent().get_node("rarity").show()
	if Globals.holding[0] == 2: # if holding tomato
		get_parent().get_node("carrot").hide()
		get_parent().get_node("corn").hide()
		get_parent().get_node("tomato").show()
		get_parent().get_node("karfiol").hide()
		get_parent().get_node("wheat").hide()
		get_parent().get_node("rarity").show()
	if Globals.holding[0] == 3: # if holding karfiol
		get_parent().get_node("carrot").hide()
		get_parent().get_node("corn").hide()
		get_parent().get_node("tomato").hide()
		get_parent().get_node("karfiol").show()
		get_parent().get_node("wheat").hide()
		get_parent().get_node("rarity").show()
	if Globals.holding[0] == 4: # if holding wheat
		get_parent().get_node("carrot").hide()
		get_parent().get_node("corn").hide()
		get_parent().get_node("tomato").hide()
		get_parent().get_node("karfiol").hide()
		get_parent().get_node("wheat").show()
		get_parent().get_node("rarity").show()
		
		
	text = str(Globals.holding[1]) # sets the rarity text
	if Globals.holding[1] == "COMMON":
		add_theme_color_override("font_color", Color.html("#F2F2F2"))
	if Globals.holding[1] == "UNCOMMON":
		add_theme_color_override("font_color", Color.html("#A8E6CF"))
	if Globals.holding[1] == "RARE":
		add_theme_color_override("font_color", Color.html("#A8E6CF"))
	if Globals.holding[1] == "EPIC":
		add_theme_color_override("font_color", Color.html("#BDB2FF"))
	if Globals.holding[1] == "LEGENDARY":
		add_theme_color_override("font_color", Color.html("#ffc900"))
	
	
	
