extends Node

var mouse_sensitivity := 0.5
var audio_volume = 0.8
var fullscreen := false

func _ready() -> void:
	set_volume(audio_volume)

func set_volume(value):
	var volume_db = linear_to_db(value)
	AudioServer.set_bus_volume_db(0, volume_db)
	audio_volume = volume_db
