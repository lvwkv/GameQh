extends Control

func _ready():
	Fade.fade_in(2)

func _on_play_pressed():
	Fade.fade_out(0.5)
	yield(get_tree().create_timer(0.5), "timeout")
	get_tree().change_scene("res://scenes/intro.tscn")

func _on_Settings_pressed():
	if SettingsManager:
		SettingsManager.open_menu()

func _on_Quit_pressed():
	get_tree().quit()

func _on_play_mouse_entered():
	pass

func _on_Settings_mouse_entered():
	pass

func _on_Quit_mouse_entered():
	pass
