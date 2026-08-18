extends Control

@onready var mouse_sens_slider: HSlider = $Options/MouseSensSlider
@onready var audio_vol_slider: HSlider = $Options/AudioVolSlider

signal startgame

func _ready() -> void:
	mouse_sens_slider.set_value_no_signal(Settings.mouse_sensitivity)
	audio_vol_slider.set_value_no_signal(0.8)

func play_hover_sound():
	$HoverSound.play()

func play_press_sound():
	$PressSound.play()

func _on_start_button_pressed() -> void:
	$PressStart.play()
	startgame.emit()


func _on_options_button_pressed() -> void:
	play_press_sound()
	$Main.visible = false
	$Options.visible = true


func _on_quit_button_pressed() -> void:
	play_press_sound()
	get_tree().quit()


func _on_mouse_sens_slider_value_changed(value: float) -> void:
	Settings.mouse_sensitivity = value
	print(Settings.mouse_sensitivity)
	


func _on_audio_vol_slider_value_changed(value: float) -> void:
	Settings.set_volume(value)
	print(Settings.audio_volume)


func _on_back_button_pressed() -> void:
	play_press_sound()
	$Options.visible = false
	$Main.visible = true
