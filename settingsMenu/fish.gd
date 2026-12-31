extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func update_fish_label():
	$SellFishOne.text = "sell one ("+str(len(Globals.selected_fish))+")"
	$SellFishAll.text = "sell all ("+str(len(Globals.selected_fish))+")"
	$HideFish.text = "toggle visibility ("+str(len(Globals.selected_fish))+")"


func _on_sell_fish_one_pressed() -> void:
	Globals.sell_one_fish()
	$"..".fill_fish()
	update_fish_label()

func _on_sell_fish_all_pressed() -> void:
	Globals.sell_all_fish()
	$"..".fill_fish()
	update_fish_label()
	
func _on_hide_fish_pressed() -> void:
	var display_fish = Globals.display_fish
	for f in Globals.selected_fish:
		if f in display_fish:
			display_fish.remove_at(display_fish.find(f))
		else:
			display_fish.append(f)
	Globals.selected_fish = []
	
	$"..".fill_fish()
	update_fish_label()
		
		
