extends Node3D


func _on_move_room_body_entered(body: Node3D) -> void:
	if body == PlayerRef.player:
		body.global_position.x += 40

func game_started():
	PlayerRef.player.start()
	$OpeningCutscene.play("start_game")


func _on_shift_house_1_body_entered(body: Node3D) -> void:
	if PlayerRef.player.started:
		print("hit shift house")
		if body == PlayerRef.player:
			body.global_position.z += 28
