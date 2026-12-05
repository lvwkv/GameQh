# ============================================================
# InteractionManager.gd - Singleton (TANPA type hint Interactable)
# ============================================================
extends Node

signal interactable_changed(interactable)
signal interacted(interactable)

var current_target = null
var player_ref = null

func _ready():
	pause_mode = Node.PAUSE_MODE_PROCESS

# ===== Registration (tanpa type hint agar tidak error) =====

func register(interactable):
	pass

func unregister(interactable):
	if current_target == interactable:
		set_target(null, null)

# ===== Target Management =====

func set_target(new_target, player):
	if current_target == new_target:
		return
	
	# Unhover lama
	if current_target and current_target.has_method("_do_unhover"):
		current_target._do_unhover(player)
	
	# Set baru
	current_target = new_target
	player_ref = player
	
	# Hover baru
	if current_target and current_target.has_method("_do_hover"):
		current_target._do_hover(player)
	
	emit_signal("interactable_changed", current_target)

func do_interact():
	if not current_target:
		return
	if current_target.has_method("can_interact") and not current_target.can_interact(player_ref):
		return
	if current_target.has_method("_do_interact"):
		current_target._do_interact(player_ref)
		emit_signal("interacted", current_target)
		
		# Single use check
		if current_target.single_use and current_target.is_used:
			set_target(null, player_ref)

func get_display_text() -> String:
	if current_target and current_target.has_method("get_display_text"):
		return current_target.get_display_text()
	return ""
