extends CanvasLayer

@onready var inventory_ui: Control = $InventoryUI
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var quest_description: Label = $InventoryUI/QuestDescription


func open_inv():
	if animation_player.is_playing():
		return
	animation_player.play("move_in")
	await animation_player.animation_finished
	inventory_ui.show()

func close_inv():
	inventory_ui.hide()
	if animation_player.is_playing():
		return
	animation_player.play_backwards("move_in")
