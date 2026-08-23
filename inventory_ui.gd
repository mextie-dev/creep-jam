extends Control

@onready var slot_1_texture: TextureRect = $Slot1/TextureRect
@onready var slot_2_texture: TextureRect = $Slot2/TextureRect
@onready var slot_3_texture: TextureRect = $Slot3/TextureRect


func refresh_icons(items):
	if items[0]:
		slot_1_texture.texture = items[0].item_icon
	if items[1]:
		slot_2_texture.texture = items[1].item_icon
	if items[2]:
		slot_3_texture.texture = items[2].item_icon
	
