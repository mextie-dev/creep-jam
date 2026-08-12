extends Node3D


func _on_move_room_body_entered(body: Node3D) -> void:
	if body == PlayerRef.player:
		body.global_position.x += 40
