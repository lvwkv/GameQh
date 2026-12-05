extends Spatial


onready var kube = get_node("MeshInstance7")

onready var anim =$MeshInstance7/AnimationPlayer

func _ready():
	# This will now loop automatically if the loop icon is active in the editor
	anim.play("rotate")
