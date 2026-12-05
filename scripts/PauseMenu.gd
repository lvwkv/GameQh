extends Control

var is_paused = false setget set_is_paused

export(String, FILE, "*.tscn") var main_menu_path = "res://scenes/mainmenu.tscn"

func set_is_paused(value):
	is_paused = value
	get_tree().paused = is_paused
	visible = is_paused

	var players = get_tree().get_nodes_in_group("player")
	var player = players[0] if players.size() > 0 else null
	if player and player.has_method("_capture_mouse"):
		player._capture_mouse(not is_paused)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE if is_paused else Input.MOUSE_MODE_CAPTURED)

func _on_ResumeButton_pressed():
	set_is_paused(false)

func _on_SettingsButton_pressed():
	if SettingsManager:
		SettingsManager.open_menu()

func _on_QuitButton_pressed():
	get_tree().paused = false
	get_tree().change_scene(main_menu_path)
