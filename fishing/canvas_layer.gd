extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.fish_caught.connect(_on_fish_caught)

func _on_fish_caught(fish: String, new_fish: bool) -> void:
	$FishedScreen.visible = true
	$Surprise.visible = true
	$Surprise/NewSticker.visible = new_fish
	$Surprise/FishSprite.texture = load("res://art/fish/" + fish + ".png")
	$Surprise/FishName.text = fish.replace("_", " ")
	
	$Shadow.size = get_window().get_viewport().get_visible_rect().size
	$Shadow.visible = true
	
	await Globals.any_key_pressed
	#print("keypressed")
	
	$Shadow.visible = false
	$FishedScreen.visible = false
	$Surprise.visible = false
	
func _on_menu_button_pressed() -> void:
	#print("triggered")

	Globals.open_menu()
	
	
func cast_animation():
	var bobber_tween = create_tween()
	print("asdflkhasdlf")
	bobber_tween.set_ease(Tween.EASE_IN)
	var final_position = Vector2(get_viewport().get_visible_rect().size.x*0.8,get_viewport().get_visible_rect().size.y-20)
	bobber_tween.tween_property($Bobber, "position", final_position, 0.4)
		
func reel_in_animation():
	var bobber_tween = create_tween()
	bobber_tween.set_ease(Tween.EASE_OUT)
	bobber_tween.tween_property($Bobber, "position", Vector2(50, 23), 0.4)
		
func caught_fish_animation():
	pass #TODO add this later
