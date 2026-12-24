extends TextureRect

@export var fish_name = "flounder"
@export var fish_number = 1

signal fish_selected(name: String)
signal fish_unselected(name:String)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var fish = load("res://art/fish/"+fish_name+".png")
	$FishSprite.texture = fish
	var fish_size = $FishSprite.get_rect().size
	$FishSprite.region_enabled = true
	$FishSprite.region_rect = Rect2(fish_size.x-16, fish_size.y/2-8, 16, 16)
	change_label(str(int(fish_number)))
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_label(num :String): 
	$Label.text = num


func _on_texture_button_toggled(toggled_on: bool) -> void:
	if toggled_on: 
		fish_selected.emit(fish_name)
	else:
		fish_unselected.emit(fish_name)
