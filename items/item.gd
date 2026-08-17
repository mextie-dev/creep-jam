extends Node3D

@export var data : ItemData
@onready var sprite_3d: Sprite3D = $Sprite3D


func _ready() -> void:
	sprite_3d.texture = data.item_icon
