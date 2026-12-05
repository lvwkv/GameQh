extends Control

var loader
var wait_frames = 1

onready var status_label = $StatusText
onready var percent_label = $PercentageText

func _ready():
	Fade.fade_in(0.3)
	# Mengambil path dari Singleton yang kita buat tadi
	var path = GameManager.target_path
	
	if path == "":
		status_label.text = "Error: Path Kosong"
		return

	loader = ResourceLoader.load_interactive(path)
	
	if loader == null:
		status_label.text = "Error: File tidak ditemukan"
		return
		
	set_process(true)

func _process(_delta):
	if loader == null:
		set_process(false)
		return

	if wait_frames > 0:
		wait_frames -= 1
		return

	var err = loader.poll()


	


	if err == ERR_FILE_EOF:
		# 1. Hentikan proses agar tidak looping lagi
		set_process(false) 
		
		# 2. Fade Out sebelum pindah
		Fade.fade_out(0.3)
		yield(get_tree().create_timer(0.3), "timeout")
		
		# 3. Ambil resource dan instansiasi scene baru
		var resource = loader.get_resource()
		var instance = resource.instance()
		
		# 4. Tambahkan scene baru ke root
		get_tree().get_root().add_child(instance)
		get_tree().set_current_scene(instance)
		
		# 5. Fade In di scene baru
		Fade.fade_in(0.5)
		
		# 6. TERAKHIR: Hapus loading screen setelah semuanya aman
		queue_free()
		
	elif err == OK:
		var progress = float(loader.get_stage()) / loader.get_stage_count()
		percent_label.text = str(int(progress * 100)) + "%"
	else:
		status_label.text = "Error Loading"
		loader = null
		 
