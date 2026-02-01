extends Camera3D

# Movement speeds
@export var move_speed: float = 10.0
@export var sprint_multiplier: float = 2.5
@export var mouse_sensitivity: float = 0.2

# Pitch limits
var pitch: float = 0.0
const MAX_PITCH = 89
const MIN_PITCH = -89

func _ready():
	# Capture the mouse for free-look
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event):
	# Escape releases the mouse
	if event is InputEventKey and event.keycode == Key.KEY_ESCAPE and event.pressed:
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _process(delta):
	handle_movement(delta)

func _input(event):
	if event is InputEventMouseMotion:
		handle_mouse_look(event)

func handle_mouse_look(event: InputEventMouseMotion):
	# Yaw: rotate around Y axis
	rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity))
	
	# Pitch: rotate camera around X axis
	pitch = clamp(pitch - event.relative.y * mouse_sensitivity, MIN_PITCH, MAX_PITCH)
	rotation_degrees.x = pitch

func handle_movement(delta):
	var direction = Vector3.ZERO
	var basis = global_transform.basis

	# Movement input
	if Input.is_action_pressed("move_forward"):
		direction -= basis.z
	if Input.is_action_pressed("move_backward"):
		direction += basis.z
	if Input.is_action_pressed("move_left"):
		direction -= basis.x
	if Input.is_action_pressed("move_right"):
		direction += basis.x

	# Normalize to avoid faster diagonal movement
	if direction != Vector3.ZERO:
		direction = direction.normalized()
	
	# Sprint multiplier
	var speed = move_speed
	#if Input.is_action_pressed("sprint"):
	#	speed *= sprint_multiplier

	# Move
	global_translate(direction * speed * delta)
