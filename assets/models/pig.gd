extends Node3D

@onready var oink_timer: Timer = $OinkTimer


func _on_oink_timer_timeout() -> void:
	var rng = randf_range(0.0, 1.0)
	if rng > 0.5:
		#print(str(self) + "oinked")
		$AudioStreamPlayer3D.play()
		rng = randf_range(1, 3)
		oink_timer.wait_time = rng
		
	else:
		#print(str(self) + "failed to oink")
		pass
