# ============================================================
# InteractionManager.gd - Singleton (Godot 3.5)
# ============================================================
extends Node

signal interactable_changed(interactable)
signal interacted(interactable)

var current_target = null
var player_ref = null

func _ready():
	pause_mode = Node.PAUSE_MODE_PROCESS

func register(interactable):
	pass

func unregister(interactable):
	if current_target == interactable:
		set_target(null, player_ref)

func set_target(new_target, player):
	if player != null:
		player_ref = player

	if current_target == new_target:
		return

	if is_instance_valid(current_target) and current_target.has_method("_do_unhover"):
		current_target._do_unhover(player_ref)

	current_target = new_target

	if current_target and current_target.has_method("_do_hover"):
		current_target._do_hover(player_ref)

	emit_signal("interactable_changed", current_target)

func do_interact():
	if not is_instance_valid(current_target):
		current_target = null
		return

	if current_target.has_method("can_interact") and not current_target.can_interact(player_ref):
		return

	# Capture state SEBELUM _do_interact (antisipasi queue_free di subclass)
	var was_single_use = false
	var was_used = false
	if current_target.has_method("_do_interact"):
		was_single_use = current_target.single_use
		was_used = current_target.is_used

	if current_target.has_method("_do_interact"):
		current_target._do_interact(player_ref)
		emit_signal("interacted", current_target)

		if was_single_use and not was_used:
			if is_instance_valid(current_target):
				set_target(null, player_ref)
			else:
				current_target = null

func get_display_text() -> String:
	if is_instance_valid(current_target) and current_target.has_method("get_display_text"):
		return current_target.get_display_text()
	return ""
