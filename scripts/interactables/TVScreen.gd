extends "res://addons/Interactable.gd"

export(PackedScene) var ui_scene_path = null
export(String) var text_on = "Matikan TV"
export(String) var text_off = "Nyalakan TV"

var is_on = false
var current_ui = null

func on_interact(player):
	is_on = not is_on
	if is_on:
		interact_text = text_on
		_show_ui(player)
	else:
		interact_text = text_off
		_hide_ui()

func _show_ui(player):
	if not ui_scene_path: return
	current_ui = ui_scene_path.instance()
	get_tree().root.add_child(current_ui)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	if player.has_method("_capture_mouse"):
		player._is_mouse_captured = false
	if current_ui.has_signal("closed"):
		current_ui.connect("closed", self, "_on_ui_closed", [player])

func _hide_ui():
	if current_ui:
		current_ui.queue_free()
		current_ui = null

func _on_ui_closed(player):
	is_on = false
	interact_text = text_off
	_hide_ui()
	if player and player.has_method("_capture_mouse"):
		player._capture_mouse(true)

func _exit_tree():
	_hide_ui()
