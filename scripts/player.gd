extends Node3D

const MOVEMENT_SPEED = 5.0
const ZOOM = 20.0

var velocity = Vector3.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Vector3.ZERO
	var rotation = 0
	var camera = $Camera3D
	if Input.is_action_pressed("move_backward"):
		direction.z += 1
	if Input.is_action_pressed("move_forward"):
		direction.z -= 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	
	if Input.is_action_pressed("move_down"):
		camera.fov -= ZOOM * delta
	if Input.is_action_pressed("move_up"):
		camera.fov += ZOOM * delta
	
	if Input.is_action_pressed("rotate_left"):
		rotation += 1
	if Input.is_action_pressed("rotate_right"):
		rotation -= 1
	
	camera.fov = clampf(camera.fov, 10.0, 120.0)
	
	rotate(Vector3.UP, rotation*delta)
	
	
	
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		translate(direction * (MOVEMENT_SPEED*(camera.fov/120.0)) * delta)
