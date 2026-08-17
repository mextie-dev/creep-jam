class_name Inventory
extends Resource

var items := [null, null, null]

func add_item(item):
	#print("hits add item")
	for i in items.size():
		if items[i] == null:
			#print ("current item null")
			items[i] = item
			print (items)
			return
	return
	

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
	if items.size() == 4:
		return false
	else: return true
