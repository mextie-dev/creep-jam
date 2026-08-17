class_name Inventory
extends Resource

var items := []

func add_item(item):
	for i in items:
		if items[i] == null:
			items[i] = item
			print(items[i.item_name])
	

func remove_item(item):
	for i in items:
		if items[i] == item:
			items[i] = null

func find_item(item):
	for i in items:
		if items[i] == item:
			return items[i]
	return ("not found")

func check_space() -> bool:
	if items.size() == 3:
		return false
	else: return true
