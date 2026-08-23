extends Node3D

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
