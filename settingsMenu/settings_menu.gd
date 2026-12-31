extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().root.size_changed.connect(_on_window_resized)
	$GlobalShadow.size = get_window().get_viewport().get_visible_rect().size
	fill_fish()
	
	
func _on_window_resized():
	$GlobalShadow.size = get_window().get_viewport().get_visible_rect().size
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func fill_fish():
	var fish_grid = $Fish/ScrollContainer/GridContainer
	for child in fish_grid.get_children():
		child.queue_free()
	
	var fish_list = Globals.inventory_fish
	for fish_name in fish_list.keys():
		var fish = load("res://settingsMenu/inventory_fish_display.tscn").instantiate()
		fish.fish_name = fish_name
		fish.fish_number = fish_list[fish_name][0]
		fish.fish_visible = (fish_name in Globals.display_fish)
		
		fish_grid.add_child(fish)
	

func _on_exit_pressed() -> void:
	Globals.selected_fish = []
	$Fish.update_fish_label()
	self.visible = false
	
	

func _on_shop_tab_pressed() -> void:
	$Shop.visible = true
	$Fish.visible = false
	$Settings.visible = false 
	$Credits.visible = false
	

func _on_fish_tab_pressed() -> void:
	fill_fish()
	
	$Shop.visible = false
	$Fish.visible = true
	$Settings.visible = false 
	$Credits.visible = false

func _on_settings_tab_pressed() -> void:
	$Shop.visible = false
	$Fish.visible = false
	$Settings.visible = true 
	$Credits.visible = false

func _on_credits_tab_pressed() -> void:
	$Shop.visible = false
	$Fish.visible = false
	$Settings.visible = false
	$Credits.visible = true

func _on_visibility_changed() -> void:
	fill_fish()


func _on_shop_visibility_changed() -> void:
	pass # Replace with function body.
