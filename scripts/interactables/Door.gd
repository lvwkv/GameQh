extends "res://addons/Interactable.gd"

export(String) var anim_open = "Buka"
export(String) var anim_close = "Tutup"
export(AudioStream) var sound_open = null
export(AudioStream) var sound_close = null

var is_open = false
onready var anim = get_node_or_null("AnimationPlayer")
onready var audio = get_node_or_null("AudioStreamPlayer3D")

func on_interact(player):
	is_open = not is_open
	if is_open:
		if anim and anim.has_animation(anim_open): anim.play(anim_open)
		interact_text = "Tutup Pintu"
		if sound_open and audio: audio.stream = sound_open; audio.play()
	else:
		if anim and anim.has_animation(anim_close): anim.play(anim_close)
		interact_text = "Buka Pintu"
		if sound_close and audio: audio.stream = sound_close; audio.play()
