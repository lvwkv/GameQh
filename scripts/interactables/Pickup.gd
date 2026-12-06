extends "res://addons/Interactable.gd"

export(String) var item_name = "Kunci"
export(String) var item_id = "key_door_1"

func on_interact(player):
	GameManager.add_item(item_id)
	print("Mengambil item: ", item_name)
	queue_free()
