extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Container/MasterAudioSlider.value = Globals.master_audio
	$Container/SfxSlider.value = Globals.sfx
	$Container/MusicSlider.value = Globals.music
	$Container/WorkSpin.value = Globals.timer_settings["study"]
	$Container/BreakSpin.value = Globals.timer_settings["short_break"]
	$Container/LongBreakSpin.value = Globals.timer_settings["long_break"]
	$Container/FishSpeed.value = Globals.fish_speed


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_reset_button_pressed() -> void:
	Globals.reset_save()
	
	
@onready var master_bus_index = AudioServer.get_bus_index("Master")
func _on_master_audio_slider_drag_ended(value_changed: bool) -> void:
	Globals.master_audio = int($Container/MasterAudioSlider.value)
	AudioServer.set_bus_volume_db(master_bus_index, linear_to_db($Container/MasterAudioSlider.value/100))

	


func _on_sfx_slider_drag_ended(value_changed: bool) -> void:
	Globals.sfx = int($Container/SfxSlider.value)


func _on_music_slider_drag_ended(value_changed: bool) -> void:
	Globals.music = int($Container/MusicSlider.value)
	

func _on_work_spin_value_changed(value: float) -> void:
	Globals.timer_settings["study"] = int(value)


func _on_break_spin_value_changed(value: float) -> void:
	Globals.timer_settings["short_break"] = int(value)
 

func _on_long_break_spin_value_changed(value: float) -> void:
	Globals.timer_settings["long_break"] = int(value)


func _on_on_top_toggled(toggled_on: bool) -> void:
	Globals.on_top = toggled_on
	if toggled_on:
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_ALWAYS_ON_TOP, true)
	else:
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_ALWAYS_ON_TOP, false)
		
func _on_fish_speed_value_changed(value: float) -> void:
	Globals.fish_speed = int(value)
