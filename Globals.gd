extends Node2D

@export var saving = false

# "name": [regular]
#@onready var inventory_fish = {
	#
#}

var inventory_fish = { }
var display_fish = []
var timer_settings = {"study": 25, "short_break": 5, "long_break":15}
var window_size: Vector2i = Vector2i(640, 640)
var fishing_streak = 0
var window_position = Vector2i(0,0)

var fullscreen: bool = false
var on_top: bool = false
var sfx: int = 100
var music: int = 100
var master_audio: int = 100
var fish_speed: int = 50
var spawn_rate: int = 50
var coins: int = 0

#TODO: custom fish? would have to chose a new rarity for them or smth

#these don't need to be saved unless you add customs later
var selected_fish = []
var trash = ["seaweed"]
var basic = ["butterfish", "brook_trout", "coral_trout", "regal_blue_tang", "flounder", "koi"]
var uncommon = ["moon_jellyfish", "horseshoe_crab", "humuhumunukunukuapua'a", "spotted_eagle_ray", "sockeye_salmon", "swordfish", "yellow_sea_sponge"]
var legendary = ["leafy_seadragon", "deep_sea_isopod", "sunfish", "sea_bunny", "favia_moon_coral"]
var stationary = ["seaweed", "yellow_sea_sponge", "favia_moon_coral"]
var crawl = ["deep_sea_isopod", "horseshoe_crab", "sea_bunny"]


const POMODORO_SCENE = preload("res://pomodoro/pomodoro_timer.tscn")
var pomodoro_timer :Control

const MENU_SCENE = preload("res://settingsMenu/settingsMenu.tscn")
var settings_menu :Control 

var settings_dict = {
	"fullscreen": fullscreen,
	"on_top": on_top,
	"sfx": sfx, 
	"music": music, 
	"master_audio": master_audio, 
	"fish_speed": fish_speed,
	"spawn_rate":spawn_rate,
	"timer_settings": timer_settings,
}

var save_dict = {
	"inventory_fish": inventory_fish,
	"display_fish":display_fish,
	"window_size": window_size,
	"window_position": window_position, 
	"fishing_streak": fishing_streak, 
	"settings_dict": settings_dict,
	"coins":coins,
}


const SAVE_DIR = "user://save_data/"
const SAVE_PATH = "user://save_data/savegame.json"

signal any_key_pressed


func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_game()
		get_tree().quit() # default behavior

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		any_key_pressed.emit()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	get_tree().set_auto_accept_quit(false)
	load_game()
	
	#applying loaded window settings
	var win = get_window()
	win.size = window_size
	if window_position != Vector2i.ZERO:
		win.position = window_position
	win.always_on_top = on_top
	win.mode = Window.MODE_FULLSCREEN if fullscreen else Window.MODE_WINDOWED
	var ui_layer = CanvasLayer.new()
	ui_layer.layer = 2
	add_child(ui_layer)
	pomodoro_timer = POMODORO_SCENE.instantiate()
	ui_layer.add_child(pomodoro_timer)
	
	settings_menu = MENU_SCENE.instantiate()
	ui_layer.add_child(settings_menu)
	settings_menu.visible = false
	
	get_window().size.x = window_size.x
	get_window().size.y = window_size.y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func open_menu():
	settings_menu.visible = true

func save_game() -> void:
	if not DirAccess.dir_exists_absolute(SAVE_DIR):
		DirAccess.make_dir_recursive_absolute(SAVE_DIR)
		
	var win = get_window()
	var current_save_data = {
		"inventory_fish": inventory_fish,
		"display_fish": display_fish,
		"fishing_streak": fishing_streak,
		"window_size": {"x": win.size.x, "y": win.size.y},
		"window_position": {"x": win.position.x, "y": win.position.y},
		"settings": {
			"fullscreen": fullscreen,
			"on_top": on_top,
			"sfx": sfx,
			"music": music,
			"master_audio": master_audio,
			"fish_speed": fish_speed,
			"spawn_rate": spawn_rate,
			"timer_settings": timer_settings
		},
		"coins": coins
	}
	
	var save_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if save_file:
		save_file.store_line(JSON.stringify(current_save_data))


func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		print("I didn't find a save file, so I'm making a new one!")
		save_game()
		return # No need to read the file we just wrote from default values

	var save_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not save_file:
		return
		
	var json_string = save_file.get_line()
	var json = JSON.new()
	var parse_result = json.parse(json_string)
	
	if parse_result == OK and typeof(json.data) == TYPE_DICTIONARY:
		var saved_data = json.data
		inventory_fish = saved_data.get("inventory_fish", inventory_fish)
		display_fish = saved_data.get("display_fish", display_fish)
		fishing_streak = int(saved_data.get("fishing_streak", fishing_streak))
		
		if saved_data.has("window_size"):
			var ws = saved_data["window_size"]
			window_size = Vector2i(int(ws["x"]), int(ws["y"]))
			
		if saved_data.has("window_position"):
			var wp = saved_data["window_position"]
			window_position = Vector2i(int(wp["x"]), int(wp["y"]))
			
		if saved_data.has("settings") and typeof(saved_data["settings"]) == TYPE_DICTIONARY:
			var s = saved_data["settings"]
			fullscreen = bool(s.get("fullscreen", fullscreen))
			on_top = bool(s.get("on_top", on_top))
			sfx = int(s.get("sfx", sfx))
			music = int(s.get("music", music))
			master_audio = int(s.get("master_audio", master_audio))
			fish_speed = int(s.get("fish_speed", fish_speed))
			spawn_rate = int(s.get("spawn_rate", spawn_rate))
			timer_settings = s.get("timer_settings", timer_settings)
		
		if saved_data.has("coins"):
			coins = saved_data.get("coins", coins)

func reset_save() -> void: 
	#reset variables to default values
	print("resetting values")
	
	inventory_fish = { }
	display_fish = []
	timer_settings = {"study": 25, "short_break": 5, "long_break":15}
	window_size= Vector2i(640, 640)
	fishing_streak = 0
	window_position = Vector2i(0,0)

	fullscreen = false
	on_top = false
	sfx= 100
	music= 100
	master_audio= 100
	fish_speed= 25
	spawn_rate= 50
	coins = 0
	save_game()


signal fish_caught(fish_name: String, is_new: bool)

func caught_fish(fish: String, new_fish: bool):
	if new_fish:
		inventory_fish[fish] = [1]
		display_fish.append(fish)
		
	else:
		inventory_fish[fish][0] += 1 
	
	fishing_streak += 1

	#print(inventory_fish)
	fish_caught.emit(fish, new_fish)



func switch_to_aquarium(PomodoroTimer: Control):
	#print("aquariuming")
	settings_menu.visible = false
	pomodoro_timer.change_outline_color(false)
	get_tree().change_scene_to_file("res://aquarium/Aquarium.tscn")


func switch_to_fishing(PomodoroTimer: Control):
	#print("fishinging")
	pomodoro_timer.change_outline_color(true)
	get_tree().change_scene_to_file("res://fishing/fishing.tscn")

func sell_one_fish():
	print("sell_one_fish")
	for f in selected_fish:
		print("remove 1 "+ f)
		if inventory_fish[f][0] < 2:
			print("deleted "+ f)
			inventory_fish.erase(f)
			display_fish.remove_at(display_fish.find(f))
		else:
			inventory_fish[f][0]-=1
		coins += 1 
	selected_fish = []

func sell_all_fish():
	print("sell_all_fish")
	for f in selected_fish:
		print("deleted all"+ f)
		coins += inventory_fish[f][0]
		inventory_fish.erase(f)
		display_fish.remove_at(display_fish.find(f))
	selected_fish = []
	
