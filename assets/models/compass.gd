extends Node3D
@onready var compass_line: Sprite3D = $CompassLine

func _process(delta: float) -> void:
	compass_line.rotation.z = PlayerRef.player.rotation.y
