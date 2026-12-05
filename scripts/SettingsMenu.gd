extends Control

onready var sensitivity_slider = $Center/VBox/Sensitivity/Slider
onready var sensitivity_value = $Center/VBox/Sensitivity/Value
onready var master_slider = $Center/VBox/MasterVolume/Slider
onready var master_value = $Center/VBox/MasterVolume/Value
onready var fullscreen_check = $Center/VBox/Fullscreen
onready var back_button = $Center/VBox/Buttons/Back
onready var reset_button = $Center/VBox/Buttons/Reset

func _ready():
	pause_mode = Node.PAUSE_MODE_PROCESS
	visible = false

	sensitivity_slider.connect("value_changed", self, "_on_sensitivity_changed")
	master_slider.connect("value_changed", self, "_on_master_changed")
	fullscreen_check.connect("toggled", self, "_on_fullscreen_toggled")
	back_button.connect("pressed", self, "_on_back_pressed")
	reset_button.connect("pressed", self, "_on_reset_pressed")

func refresh():
	sensitivity_slider.value = SettingsManager.mouse_sensitivity
	master_slider.value = SettingsManager.master_volume
	fullscreen_check.pressed = SettingsManager.fullscreen
	_update_labels()

func _update_labels():
	sensitivity_value.text = String(stepify(SettingsManager.mouse_sensitivity, 0.01))
	master_value.text = str(int(SettingsManager.master_volume * 100)) + "%"

func _on_sensitivity_changed(v):
	SettingsManager.set_mouse_sensitivity(v)
	_update_labels()

func _on_master_changed(v):
	SettingsManager.set_master_volume(v)
	_update_labels()

func _on_fullscreen_toggled(pressed):
	SettingsManager.set_fullscreen(pressed)

func _on_back_pressed():
	SettingsManager.close_menu()

func _on_reset_pressed():
	SettingsManager.reset_defaults()
	refresh()
