extends Control

var selected_fish_count
var selected_fish
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	selected_fish_count = 0
	selected_fish = []


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

	
func update_fish_label():
	$SellFishOne.text = "sell one ("+str(selected_fish_count)+")"
	$SellFishAll.text = "sell all ("+str(selected_fish_count)+")"
	$HideFish.text = "hide ("+str(selected_fish_count)+")"


func _on_sell_fish_one_pressed() -> void:
	Globals.sell_one_fish()
	$"..".fill_fish()

func _on_sell_fish_all_pressed() -> void:
	Globals.sell_all_fish()
	$"..".fill_fish()
	
func _on_hide_fish_pressed() -> void:
	pass # Replace with function body.
