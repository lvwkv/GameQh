extends Control

func _ready():
	Fade.fade_in(2)
	
   

func _on_play_pressed():
	Fade.fade_in(2)
	get_tree().change_scene("res://scenes/intro.tscn")
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
## 1. Simpan tujuan ke Singleton
#	GameManager.target_path = "res://scenes/maptest.tscn"
#
#	# 3. Lakukan Fade Out
#	Fade.fade_out(0.5)
#
#	# 4. TUNGGU sampai animasi fade selesai (0.5 detik)
#	# Tanpa baris ini, scene langsung pindah tanpa animasi fade
#	yield(get_tree().create_timer(0.5), "timeout")
#
#	# 5. Baru pindah ke Loading Screen
#	get_tree().change_scene("res://addons/LoadingScreen.tscn")



func _on_Settings_pressed():
	pass



	pass # Replace with function body.
func _on_Quit_pressed():
	get_tree().quit()


func _on_play_mouse_entered():
	pass # Replace with function body.


func _on_Settings_mouse_entered():
	pass # Replace with function body.


func _on_Quit_mouse_entered():
	pass # Replace with function body.
