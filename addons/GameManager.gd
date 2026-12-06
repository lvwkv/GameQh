extends Node

var target_path = ""
var inventory = []

func add_item(item_id):
	if not has_item(item_id):
		inventory.append(item_id)
		print("Inventory: ", inventory)

func has_item(item_id):
	return item_id in inventory
