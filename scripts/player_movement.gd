extends Node3D

const MOVEMENT_SPEED = 5.0
const ZOOM = 15.0

@onready var focus: Node3D = $Focus
@onready var camera: Camera3D = $Focus/Camera3D
@export var settlement_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	player_movement(delta)

func player_movement(delta: float) -> void:
	var direction = Vector3.ZERO
	var rotation_angle = 0
	var sprint = 1.0
	if Input.is_action_pressed("move_backward"):
		direction.z += 1
	if Input.is_action_pressed("move_forward"):
		direction.z -= 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_down"):
		camera.position.y -= ZOOM * delta * 2
		camera.position.z -= ZOOM * delta
	if Input.is_action_pressed("move_up"):
		camera.position.y += ZOOM * delta * 2
		camera.position.z += ZOOM * delta
	if Input.is_action_pressed("rotate_left"):
		rotation_angle += 1
	if Input.is_action_pressed("rotate_right"):
		rotation_angle -= 1
	if Input.is_physical_key_pressed(KEY_SHIFT):
		sprint = 2.0
	camera.position.y = clampf(camera.position.y, Globals.MAX_TERRAIN_HEIGHT, Globals.MAX_TERRAIN_HEIGHT*10*2)
	camera.position.z = clampf(camera.position.z, Globals.MAX_TERRAIN_HEIGHT*2, Globals.MAX_TERRAIN_HEIGHT*10)
	
	rotate(Vector3.UP, rotation_angle*delta)
	
	camera.look_at(focus.global_position)
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		direction = direction * (MOVEMENT_SPEED*(camera.fov/120.0)) * sprint * delta * camera.position.y
		translate(direction)
