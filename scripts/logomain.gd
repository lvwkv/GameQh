extends Node

func _ready():
	yield(get_tree(), "idle_frame")
	
	# 1. Buat fader
	var fader = Fade.fade_in(1.6)
	
	# PENTING: Matikan fitur hapus otomatis agar fader tidak jadi 'null'
	fader.auto_free = false 
	
	yield(fader, "finished")
	
	# 2. Tunggu logo tampil
	yield(get_tree().create_timer(1.6), "timeout")
	
	# 3. Sekarang fader masih ada di memori, jadi tidak akan error
	fader._fade("FadeOut", 2.0) 
	yield(fader, "finished")
	
	# 4. Pindah scene
	get_tree().change_scene("res://scenes/mainmenu.tscn")
