extends "res://scripts/interactables/Door.gd"

export(String) var required_key_id = ""

func on_interact(player):
	if required_key_id != "" and not GameManager.has_item(required_key_id):
		print("Pintu terkunci! Butuh: ", required_key_id)
		interact_text = "Terkunci"
		return
	
	.on_interact(player)
	interact_text = "Buka Pintu"
