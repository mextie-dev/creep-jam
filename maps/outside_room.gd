extends Node3D

@onready var thing: Node3D = $Markers/Thing


var jump_music = preload("res://sounds/23980 Der er måske en lille pige, der drømmer om dig.mp3")

func _on_move_room_body_entered(body: Node3D) -> void:
	if body == PlayerRef.player:
		body.global_position.x += 40

func game_started():
	PlayerRef.player.start()
	$OpeningCutscene.play("start_game")


func _on_shift_house_1_body_entered(body: Node3D) -> void:
	#await get_tree().process_frame
	print("hit shift house")
	if body == PlayerRef.player:
		body.global_position.z += 28


func _on_shift_house_2_body_entered(body: Node3D) -> void:
	await get_tree().process_frame
	print("hit shift house")
	if body == PlayerRef.player:
		body.global_position.z += 32


func _on_door_end() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	if PlayerRef.player.inventory.check_full():
		get_tree().change_scene_to_file("res://maps/end2_cutscene.tscn")
	else:
		get_tree().change_scene_to_file("res://maps/end1_cutscene.tscn")
		


func _on_hallway_shift_body_entered(body: Node3D) -> void:
	if body == PlayerRef.player:
		var tween = get_tree().create_tween()
		tween.tween_property(thing, "global_position", thing.global_position + Vector3(0,0, 30), .5)


func _on_thing_thing_hit() -> void:
	PlayerRef.player.music.stream = jump_music
	PlayerRef.player.music.volume_db = -12.0
	PlayerRef.player.music.play()
	PlayerRef.player.global_position.x += 16
	
