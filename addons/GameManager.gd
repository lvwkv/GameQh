extends Node

var target_path = ""

#cara pake loading screen + UniversalFade
#func _on_namabutton_pressed():
#	# 1. Simpan tujuan ke Singleton
#	GameManager.target_path = "res://scenes/namascene.tscn" 
#
#	# 2. Lakukan Fade Out
#	Fade.fade_out(0.5)
#
#	# 2. TUNGGU sampai animasi fade selesai (0.5 detik)
#	# Tanpa baris ini, scene langsung pindah tanpa animasi fade
#	yield(get_tree().create_timer(0.5), "timeout")
#
#	# 2. Baru pindah ke Loading Screen
#	get_tree().change_scene("res://addons/LoadingScreen.tscn")
