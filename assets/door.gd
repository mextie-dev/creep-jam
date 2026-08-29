extends Node3D

@onready var timer: Timer = $Timer
@onready var animated_sprite_3d: AnimatedSprite3D = $AnimatedSprite3D

@onready var open_door: AudioStreamPlayer3D = $open_door
@onready var close_door: AudioStreamPlayer3D = $close_door

@export var works := true
@export var location : Marker3D
@export var music : AudioStream
@export var ambience : AudioStream
@export var color : Color
@export var locked := false
@export var key_id : String
@export var quest : String

@export var world_environment : WorldEnvironment

@export var end_door := false

signal end

func _ready() -> void:
	if !works:
		self.process_mode = Node.PROCESS_MODE_DISABLED
	timer.timeout.connect(close)

func open():
	animated_sprite_3d.frame = 1
	open_door.play()
	await get_tree().create_timer(1).timeout
	PlayerRef.player.do_blackout()
	timer.start()


func close():
	if end_door:
		end.emit()
		return
	world_environment.environment.fog_light_color = color
	if world_environment.environment.fog_light_color == Color.BLACK:
		print("hit")
		world_environment.environment.fog_height_density = -6
	else:
		world_environment.environment.fog_height_density = 0
	PlayerRef.player.music.stream = music
	PlayerRef.player.ambience.stream = ambience
	PlayerRef.player.door_close.play()
	PlayerRef.player.global_position = location.global_position
	PlayerRef.player.pause_menu.quest_description.text = quest
	PlayerRef.player.do_blackout()
	animated_sprite_3d.frame = 0

func unlock():
	pass
