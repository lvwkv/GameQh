# ============================================================
# SettingsManager.gd - Autoload, save/load settings (Godot 3.5)
# ============================================================
extends CanvasLayer

const SAVE_PATH = "user://settings.cfg"
const DEFAULT_SENSITIVITY = 0.52
const DEFAULT_MASTER_VOLUME = 1.0
const DEFAULT_FULLSCREEN = false

var mouse_sensitivity = DEFAULT_SENSITIVITY
var master_volume = DEFAULT_MASTER_VOLUME
var fullscreen = DEFAULT_FULLSCREEN

var _settings_menu = null

func _ready():
	pause_mode = Node.PAUSE_MODE_PROCESS
	layer = 50
	load_settings()
	apply_all()

	# Instance SettingsMenu sebagai child autoload (selalu ada di tree)
	var menu_scene = load("res://scenes/SettingsMenu.tscn")
	if menu_scene:
		_settings_menu = menu_scene.instance()
		_settings_menu.visible = false
		add_child(_settings_menu)

func load_settings():
	var cfg = ConfigFile.new()
	var err = cfg.load(SAVE_PATH)
	if err != OK:
		return
	mouse_sensitivity = cfg.get_value("input", "mouse_sensitivity", DEFAULT_SENSITIVITY)
	master_volume = cfg.get_value("audio", "master", DEFAULT_MASTER_VOLUME)
	fullscreen = cfg.get_value("display", "fullscreen", DEFAULT_FULLSCREEN)

func save_settings():
	var cfg = ConfigFile.new()
	cfg.set_value("input", "mouse_sensitivity", mouse_sensitivity)
	cfg.set_value("audio", "master", master_volume)
	cfg.set_value("display", "fullscreen", fullscreen)
	cfg.save(SAVE_PATH)

func apply_all():
	apply_audio()
	apply_display()

func apply_audio():
	if AudioServer.get_bus_count() > 0:
		AudioServer.set_bus_volume_db(0, linear2db(clamp(master_volume, 0.0001, 1.0)))
		AudioServer.set_bus_mute(0, master_volume <= 0.001)

func apply_display():
	if fullscreen:
		OS.window_fullscreen = true
	else:
		OS.window_fullscreen = false

func set_mouse_sensitivity(v):
	mouse_sensitivity = clamp(v, 0.05, 2.0)
	save_settings()

func set_master_volume(v):
	master_volume = clamp(v, 0.0, 1.0)
	apply_audio()
	save_settings()

func set_fullscreen(v):
	fullscreen = v
	apply_display()
	save_settings()

func reset_defaults():
	mouse_sensitivity = DEFAULT_SENSITIVITY
	master_volume = DEFAULT_MASTER_VOLUME
	fullscreen = DEFAULT_FULLSCREEN
	apply_all()
	save_settings()

func open_menu():
	if not _settings_menu:
		return
	_settings_menu.refresh()
	_settings_menu.visible = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func close_menu():
	if not _settings_menu:
		return
	_settings_menu.visible = false
	# Kalau game tidak paused, kembalikan mouse capture ke player
	if not get_tree().paused:
		var players = get_tree().get_nodes_in_group("player")
		if players.size() > 0 and players[0].has_method("_capture_mouse"):
			players[0]._capture_mouse(true)
