extends KinematicBody

# --- Konstanta ---
const GRAVITY = 20.0
const MAX_SPEED = 7.0
const SPRINT_SPEED = 14.0
const MOVE_ACCEL = 10.0
const MOVE_DEACCEL = 15.0
const MAX_SLOPE_ANGLE = deg2rad(40.0)
const FLOOR_SNAP_LENGTH = 0.2
const MIN_FLOOR_Y_VELOCITY = -0.5
const INTERACT_DISTANCE = 3.0

const MAX_CAMERA_X_DEGREE = 70.0
const MOUSE_SENSITIVITY = 0.52
const CAMERA_BOB_SPEED = 12.0
const CAMERA_BOB_HEIGHT = 0.2
const VIEWBOB_INTERP_SPEED = 10.0

# --- Nodes ---
export(NodePath) var pause_menu_path = NodePath()
onready var _pause_menu_node = get_node(pause_menu_path) if pause_menu_path else null

onready var _camera = $RotationHelper/Camera
onready var _rotation_helper = $RotationHelper
onready var _raycast = $RotationHelper/InteractRaycast
onready var _flashlight = $RotationHelper/Camera/Flashlight
onready var _interact_ui = $RotationHelper/Camera/InteractUI

# --- State ---
var velocity := Vector3.ZERO
var _is_mouse_captured := true
var _viewbob_timer := 0.0
var _is_sprinting := false

func _ready():
	_setup_raycast()
	_setup_flashlight()
	_setup_pause_menu()
	_setup_interact_ui()
	pause_mode = Node.PAUSE_MODE_PROCESS

func _setup_raycast():
	if _raycast:
		_raycast.enabled = true
		_raycast.cast_to = Vector3(0, 0, -INTERACT_DISTANCE)
		_raycast.collide_with_areas = true
		_raycast.collide_with_bodies = true

func _setup_flashlight():
	if _flashlight:
		_flashlight.visible = false

func _setup_pause_menu():
	if not _pause_menu_node:
		_pause_menu_node = find_node("PauseMenu", true, false)
	if _pause_menu_node:
		_pause_menu_node.visible = false

func _setup_interact_ui():
	if _interact_ui:
		_interact_ui.visible = false
	if InteractionManager:
		if not InteractionManager.is_connected("interactable_changed", self, "_on_interactable_changed"):
			InteractionManager.connect("interactable_changed", self, "_on_interactable_changed")

func _input(event: InputEvent):
	if _is_mouse_captured and event is InputEventMouseMotion:
		_rotate_camera(event.relative * -MOUSE_SENSITIVITY)
	
	if event.is_action_pressed("ui_cancel"):
		_toggle_pause()
		get_tree().set_input_as_handled()
	
	if not _is_mouse_captured and not get_tree().paused:
		if event is InputEventMouseButton and event.pressed:
			_capture_mouse(true)
			get_tree().set_input_as_handled()
	
	if event.is_action_pressed("interact"):
		if InteractionManager:
			InteractionManager.do_interact()
		get_tree().set_input_as_handled()
	
	if event.is_action_pressed("flashlight"):
		if _flashlight:
			_flashlight.visible = not _flashlight.visible
		get_tree().set_input_as_handled()

func _physics_process(delta: float):
	if get_tree().paused:
		return
	
	var input_vector = _get_input_vector()
	
	# ==========================================
	# FIX: HOLD SHIFT LANGSUNG LARI (TANPA W)
	# ==========================================
	if Input.is_action_pressed("sprint"):
		input_vector.y = 1.0 # Otomatis jalankan ke depan (forward)
	# ==========================================
	
	var is_walking = input_vector.length() > 0.0
	if is_walking:
		input_vector = input_vector.normalized()
	
	_is_sprinting = is_walking and Input.is_action_pressed("sprint")
	var speed = SPRINT_SPEED if _is_sprinting else MAX_SPEED
	
	_apply_movement(delta, input_vector, speed, is_walking)
	_update_interact_raycast()

func _get_input_vector() -> Vector2:
	var v = Vector2.ZERO
	v.x += Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	v.y += Input.get_action_strength("move_forward") - Input.get_action_strength("move_back")
	return v

func _apply_movement(delta: float, input: Vector2, speed: float, is_walking: bool):
	var forward = -_camera.global_transform.basis.z
	var right = _camera.global_transform.basis.x
	var dir = (forward * input.y + right * input.x)
	dir.y = 0
	if dir.length_squared() > 0:
		dir = dir.normalized()
	
	velocity.y -= GRAVITY * delta
	
	var h_vel = Vector3(velocity.x, 0, velocity.z)
	var target = dir * speed
	
	var accel = MOVE_ACCEL
	if _is_sprinting:
		accel = MOVE_ACCEL * 1.5
	if dir.dot(h_vel) <= 0:
		accel = MOVE_DEACCEL
	
	h_vel = h_vel.linear_interpolate(target, accel * delta)
	velocity.x = h_vel.x
	velocity.z = h_vel.z
	
	var on_floor = is_on_floor()
	velocity = move_and_slide_with_snap(
		velocity,
		-get_floor_normal() * FLOOR_SNAP_LENGTH if on_floor else Vector3.ZERO,
		Vector3.UP, true, 4, MAX_SLOPE_ANGLE
	)
	
	if on_floor and velocity.y < MIN_FLOOR_Y_VELOCITY:
		velocity.y = MIN_FLOOR_Y_VELOCITY
	
	# Viewbob
	if is_walking and on_floor:
		var mult = 1.5 if _is_sprinting else 1.0
		var speed_factor = speed / 7.0
		_viewbob_timer += delta * CAMERA_BOB_SPEED * speed_factor * mult
	else:
		_viewbob_timer = 0.0
	
	var bob_y = sin(_viewbob_timer) * CAMERA_BOB_HEIGHT
	var bob_roll = sin(_viewbob_timer + PI) * 0.03 if is_walking else 0.0
	
	_camera.transform.origin = _camera.transform.origin.linear_interpolate(
		Vector3(0, bob_y, 0), VIEWBOB_INTERP_SPEED * delta)
	_camera.rotation.z = lerp(_camera.rotation.z, deg2rad(bob_roll), VIEWBOB_INTERP_SPEED * delta)

func _update_interact_raycast():
	if not _raycast or not InteractionManager:
		return
	
	_raycast.force_raycast_update()
	
	var target = null
	
	if _raycast.is_colliding():
		var collider = _raycast.get_collider()
		if collider and collider.is_in_group("interactable"):
			target = collider
	
	InteractionManager.set_target(target, self)

func _on_interactable_changed(interactable):
	if _interact_ui:
		var text = InteractionManager.get_display_text()
		if text.empty():
			_interact_ui.visible = false
		else:
			_interact_ui.text = text
			_interact_ui.visible = true

func _toggle_pause():
	var will_pause = not get_tree().paused
	get_tree().paused = will_pause
	
	if will_pause:
		if _pause_menu_node:
			_pause_menu_node.visible = true
		_capture_mouse(false)
	else:
		if _pause_menu_node:
			_pause_menu_node.visible = false
		_capture_mouse(true)

func _capture_mouse(capture: bool):
	_is_mouse_captured = capture
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED if capture else Input.MOUSE_MODE_VISIBLE)

func _rotate_camera(amount: Vector2):
	var new_x = _rotation_helper.rotation_degrees.x + amount.y
	_rotation_helper.rotation_degrees.x = clamp(new_x, -MAX_CAMERA_X_DEGREE, MAX_CAMERA_X_DEGREE)
	rotate_y(deg2rad(amount.x))
