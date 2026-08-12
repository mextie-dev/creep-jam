extends Node
class_name FootstepManager



# needs to be the names of the gridmaps
@export var footstep_sounds: Dictionary[String, AudioStream] = {}
@export var default_footstep_sound : AudioStream
@export var audio_player : AudioStreamPlayer


## needs raycast's get_collider(), plus
## position raycast.get_collision_point()
func play_footstep(collider: Object, hit_position: Vector3 = Vector3.ZERO) -> void:
	var sound := _resolve_sound(_get_surface_key(collider, hit_position))
	if sound == null:
		return
	audio_player.stream = sound
	audio_player.pitch_scale = randf_range(0.92, 1.08)
	audio_player.play()
	
	
	
func _get_surface_key(collider: Object, hit_position: Vector3) -> String:
	if collider is GridMap:
		
		var cell = collider.local_to_map(collider.to_local(hit_position))
		var item_id = collider.get_cell_item(cell)
		
		if item_id != GridMap.INVALID_CELL_ITEM and collider.mesh_library:
			return collider.mesh_library.get_item_name(item_id)
		return ""
	if collider.has_meta("surface_type"):
		return String(collider.get_meta("surface_type"))
	return ""
	
	
	
func _resolve_sound(surface_key: String) -> AudioStream:
	if surface_key != "" and footstep_sounds.has(surface_key):
		var entry = footstep_sounds[surface_key]
		if entry is Array:
			return entry[randi() % entry.size()] if not entry.is_empty() else default_footstep_sound
		return entry
	return default_footstep_sound
