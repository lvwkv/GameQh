# ============================================================
# Interactable.gd - Base class (PAKAI GROUPS, bukan class_name)
# ============================================================
extends Spatial

export(String) var interact_text = "kubus gaje"
export(bool) var single_use = false
export(bool) var auto_register = true

var is_used := false

signal interacted(player)
signal hovered(player)
signal unhovered(player)

func _ready():
	# PAKAI GROUP - ini yang membuatnya mudah dideteksi
	add_to_group("interactable")
	
	if auto_register and InteractionManager:
		InteractionManager.register(self)

func _exit_tree():
	if InteractionManager:
		InteractionManager.unregister(self)

# ===== Override ini di script turunan =====

func can_interact(player) -> bool:
	if single_use and is_used:
		return false
	return true

func on_interact(player):
	pass

func on_hover(player):
	pass

func on_unhover(player):
	pass

# ===== Internal =====

func _do_interact(player):
	if not can_interact(player):
		return
	is_used = true
	on_interact(player)
	emit_signal("interacted", player)

func _do_hover(player):
	on_hover(player)
	emit_signal("hovered", player)

func _do_unhover(player):
	on_unhover(player)
	emit_signal("unhovered", player)

func get_display_text() -> String:
	if single_use and is_used:
		return ""
	return "[E] " + interact_text
