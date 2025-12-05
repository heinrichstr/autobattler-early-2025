extends Camera3D

@export var move_speed := 20.0
@export var mouse_sensitivity := 0.002
@export var fast_multiplier := 3.0

var rot_x := 0.0   # pitch
var rot_y := 0.0   # yaw
var running = false

func _ready():
	pass

func _unhandled_input(event):
# mouse look
	if event is InputEventMouseMotion:
		if running:
			rot_y -= event.relative.x * mouse_sensitivity
			rot_x -= event.relative.y * mouse_sensitivity
			rot_x = clamp(rot_x, -1.5, 1.5)   # prevent flipping
			rotation = Vector3(rot_x, rot_y, 0)
	
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
			running = true
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			running = false
		

func _process(delta):
	if running:
		var speed := move_speed
		if Input.is_action_pressed("ui_accept"):  # shift for fast
			speed *= fast_multiplier
		
		var dir := Vector3.ZERO
		
		if Input.is_action_pressed("move_forward"):
			dir -= transform.basis.z
		if Input.is_action_pressed("move_backward"):
			dir += transform.basis.z
		if Input.is_action_pressed("move_left"):
			dir -= transform.basis.x
		if Input.is_action_pressed("move_right"):
			dir += transform.basis.x
		if Input.is_action_pressed("move_up"):
			dir += Vector3.UP
		if Input.is_action_pressed("move_down"):
			dir -= Vector3.UP
		
		if dir != Vector3.ZERO:
			global_position += dir.normalized() * speed * delta
