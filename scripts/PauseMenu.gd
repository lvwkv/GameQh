extends Control

var is_paused = false setget set_is_paused

# Ganti path ini sesuai dengan lokasi file Main Menu kamu
export(String, FILE, "*.tscn") var main_menu_path = "res://scenes/mainmenu.tscn"

# Mengambil referensi node audio agar mudah dipanggil
#onready var hover_sfx = $HoverSound
#onready var click_sfx = $ClickSound

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		self.is_paused = !is_paused

func set_is_paused(value):
	is_paused = value
	get_tree().paused = is_paused
	visible = is_paused
	
	if is_paused:
		# Munculkan mouse saat pause
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		# SEMBUNYIKAN mouse saat main lagi
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func _on_ResumeButton_pressed():
	# 1. Lanjutkan game
	get_tree().paused = false
	
	# 2. Sembunyikan menu
	hide()
	
	# 3. PENTING: Paksa Player untuk mengunci mouse lagi
	# Kita cari node Player menggunakan grup "player" yang kita set sebelumnya
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		var player = players[0]
		# Panggil fungsi capture mouse agar kamera bisa berputar lagi
		if player.has_method("_capture_mouse"):
			player._capture_mouse(true)

func _on_SettingsButton_pressed():
	#click_sfx.play() # Putar suara klik
	print("Settings menu coming soon!")

func _on_QuitButton_pressed():
	#click_sfx.play() # Putar suara klik
	# Unpause dulu supaya scene main menu tidak freeze
	get_tree().paused = false
	get_tree().change_scene(main_menu_path)

# --- BAGIAN SOUND EFFECTS HOVER ---
#
#func _on_ResumeButton_mouse_entered():
#	hover_sfx.play()
#
#func _on_SettingsButton_mouse_entered():
#	hover_sfx.play()
#
#func _on_QuitButton_mouse_entered():
#	hover_sfx.play()
