extends TextureRect

@export var fish_name = "flounder"
@export var fish_number = 1
@export var fish_visible = true



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var fish = load("res://art/fish/"+fish_name+".png")
	$FishSprite.texture = fish
	var fish_size = $FishSprite.get_rect().size
	$FishSprite.region_enabled = true
	$FishSprite.region_rect = Rect2(fish_size.x-16, fish_size.y/2-8, 16, 16)
	change_label(str(int(fish_number)))
	$X.visible = not fish_visible
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_label(num :String): 
	$Label.text = num
	
func _on_texture_button_toggled(toggled_on: bool) -> void:
	
	if toggled_on: 
		Globals.selected_fish.append(fish_name)
	else:
		Globals.selected_fish.remove_at(Globals.selected_fish.find(fish_name))
	print("changed"+ str(Globals.selected_fish))
	$"../../..".update_fish_label()
