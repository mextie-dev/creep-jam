class_name Inventory
extends Node

var items := [null, null, null]

@export var ui : Control

func add_item(item):
	#print("hits add item")
	for i in items.size():
		if items[i] == null:
			#print ("current item null")
			items[i] = item
			print (items)
			ui.refresh_icons(items)
			return
			
	return
	

func remove_item(item):
	for i in items:
		if items[i] == item:
			items[i] = null
	ui.refresh_icons()
	
	

func find_item(item):
	for i in items:
		if items[i] == item:
			return items[i]
	return ("not found")

func check_space() -> bool:
	if items.size() == 4:
		return false
	else: return true

func check_full() -> bool:
	if items.size() > 3:
		return true
	else: return false
