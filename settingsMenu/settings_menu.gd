extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Fish/GridContainer.add_child(load("res://settingsMenu/inventory_fish_display.tscn").instantiate())
	$Fish/GridContainer.add_child(load("res://settingsMenu/inventory_fish_display.tscn").instantiate())
	$Fish/GridContainer.add_child(load("res://settingsMenu/inventory_fish_display.tscn").instantiate())
	$Fish/GridContainer.add_child(load("res://settingsMenu/inventory_fish_display.tscn").instantiate())
	$Fish/GridContainer.add_child(load("res://settingsMenu/inventory_fish_display.tscn").instantiate())
	$Fish/GridContainer.add_child(load("res://settingsMenu/inventory_fish_display.tscn").instantiate())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_exit_pressed() -> void:
	self.visible = false

func _on_shop_tab_pressed() -> void:
	$Shop.visible = true
	$Fish.visible = false
	$Settings.visible = false 

func _on_fish_tab_pressed() -> void:
	$Shop.visible = false
	$Fish.visible = true
	$Settings.visible = false 

func _on_settings_tab_pressed() -> void:
	$Shop.visible = false
	$Fish.visible = false
	$Settings.visible = true 
