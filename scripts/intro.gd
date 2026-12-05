extends Control

onready var intro = $IntroLabel
onready var prompt = $PressAnyKey
onready var timer = $Timer

var full_text = "selalu\n ada\n dihatimu\n kamu\n yank\n yank\n ."

var index = 0
export var typing_speed = 0.05
var is_typing = true
var blink = false
var is_transitioning = false # Tambahan: cegah double click/press

func _ready():
	Fade.fade_in(2)
	intro.text = ""
	prompt.visible = false
	timer.wait_time = typing_speed
	timer.start()

func _on_Timer_timeout():
	if is_typing:
		if index < full_text.length():
			index += 1
			intro.text = full_text.substr(0, index)
		else:
			is_typing = false
			prompt.visible = true
			timer.wait_time = 0.6
	else:
		blink = !blink
		prompt.visible = blink

func _input(event):
	# Jika sedang proses pindah scene, abaikan input lain
	if is_transitioning:
		return

	if not event.is_pressed():
		return

	# Jika masih ngetik, langsung munculkan semua teks
	if is_typing:
		intro.text = full_text
		is_typing = false
		prompt.visible = true
		timer.wait_time = 0.6
		return

	# Jika sudah selesai ngetik dan pencet tombol
	if event is InputEventKey and not event.echo:
		start_loading_transition()

func start_loading_transition():
	is_transitioning = true
	
	# 1. Simpan tujuan ke Singleton
	GameManager.target_path = "res://scenes/maptest.tscn"
	
	# 2. Matikan kedipan prompt agar terlihat bersih
	timer.stop()
	prompt.visible = true 
	
	# 3. Lakukan Fade Out
	Fade.fade_out(0.5)
	
	# 4. TUNGGU sampai animasi fade selesai (0.5 detik)
	# Tanpa baris ini, scene langsung pindah tanpa animasi fade
	yield(get_tree().create_timer(0.5), "timeout")
	
	# 5. Baru pindah ke Loading Screen
	get_tree().change_scene("res://addons/LoadingScreen.tscn")
