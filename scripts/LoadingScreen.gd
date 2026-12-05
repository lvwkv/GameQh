extends Control

var loader
var wait_frames = 1

onready var status_label = $StatusText
onready var percent_label = $PercentageText

func _ready():
	Fade.fade_in(0.3)
	var path = GameManager.target_path

	if path == "":
		status_label.text = "Error: Path Kosong"
		_recover()
		return

	loader = ResourceLoader.load_interactive(path)

	if loader == null:
		status_label.text = "Error: File tidak ditemukan"
		_recover()
		return

	set_process(true)

func _recover():
	set_process(false)
	yield(get_tree().create_timer(2.0), "timeout")
	get_tree().change_scene("res://scenes/mainmenu.tscn")

func _process(_delta):
	if loader == null:
		set_process(false)
		return

	if wait_frames > 0:
		wait_frames -= 1
		return

	var err = loader.poll()

	if err == ERR_FILE_EOF:
		set_process(false)
		Fade.fade_out(0.3)
		yield(get_tree().create_timer(0.3), "timeout")

		var resource = loader.get_resource()
		if not resource or not (resource is PackedScene):
			status_label.text = "Error: Resource Invalid"
			_recover()
			return

		var instance = resource.instance()
		if not instance:
			status_label.text = "Error: Instance Failed"
			_recover()
			return

		get_tree().get_root().add_child(instance)
		get_tree().set_current_scene(instance)
		Fade.fade_in(0.5)
		queue_free()

	elif err == OK:
		var progress = float(loader.get_stage()) / loader.get_stage_count()
		percent_label.text = str(int(progress * 100)) + "%"
	else:
		status_label.text = "Error Loading"
		loader = null
		_recover()
