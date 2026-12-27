extends Control

var selected_fish_count
var selected_fish
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	selected_fish_count = 0
	selected_fish = []
	$ScrollContainer/GridContainer/InventoryFishDisplay.fish_selected.connect(_on_inventory_fish_display_fish_selected)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_sell_fish_button_pressed() -> void:
	$SellFishOne/CoinSound.play()

#on sell_button click:
# - loop selected_fish:
#	 - FISH blue rect off
#	 - modify globals.inventory_fish & display_fish 
#- selected_fish_count = 0
#- selected_fish = []


func _on_inventory_fish_display_fish_selected(fish_name: String) -> void:
	print("fish was selected")
	selected_fish_count += 1
	selected_fish.append(fish_name)
	update_fish_label()

func _on_inventory_fish_display_fish_unselected(fish_name: String) -> void:
	print("fish was unselected")
	
	selected_fish_count -= 1
	selected_fish.pop(fish_name)
	update_fish_label()
	
func update_fish_label():
	$SellFishOne.text = "sell one ("+str(selected_fish_count)+")"
	$SellFishAll.text = "sell all ("+str(selected_fish_count)+")"
	$HideFish.text = "hide ("+str(selected_fish_count)+")"
