extends CanvasLayer
signal closed
func _ready():
	$CloseButton.connect("pressed", self, "_on_close")
func _input(event):
	if event.is_action_pressed("ui_cancel"): _on_close()
func _on_close():
	emit_signal("closed")
	queue_free()
