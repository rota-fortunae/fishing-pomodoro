extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Container/MasterAudioSlider.value = Globals.master_audio
	$Container/SfxSlider.value = Globals.sfx
	$Container/MusicSlider.value = Globals.music
	$Container/WorkSpin.value = Globals.timer_settings["study"]
	$Container/BreakSpin.value = Globals.timer_settings["short_break"]
	$Container/LongBreakSpin.value = Globals.timer_settings["long_break"]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_reset_button_pressed() -> void:
	Globals.reset_save()
	
	

func _on_master_audio_slider_drag_ended(value_changed: bool) -> void:
	Globals.master_audio = int($Container/MasterAudioSlider.value)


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
