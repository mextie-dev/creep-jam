extends Node3D

signal thing_hit

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body == PlayerRef.player:
		thing_hit.emit()
