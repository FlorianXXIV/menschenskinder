extends StaticBody3D

@onready var collision_shape: CollisionShape3D = $CollisionShape3D
@onready var mesh_instance: MeshInstance3D = $MeshInstance3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var heightmap: HeightMapShape3D = collision_shape.shape
	var plane: PlaneMesh = mesh_instance.mesh
	var TEST_HEIGHTMAP = ResourceLoader.load("res://assets/models/test-heightmap.exr")
	var height_image = TEST_HEIGHTMAP.get_image()
	
	height_image.crop(Globals.MAP_SIZE_NORMAL.x, Globals.MAP_SIZE_NORMAL.y)
	height_image.decompress()
	height_image.convert(Image.FORMAT_RF)
	heightmap.map_width = Globals.MAP_SIZE_NORMAL.x;
	heightmap.map_depth = Globals.MAP_SIZE_NORMAL.y;
	plane.size = height_image.get_size();
	# called from the MeshInstance3D
	plane.material.set_shader_parameter("height_scale", 20)
	heightmap.update_map_data_from_image(height_image, 0.0, Globals.MAX_TERRAIN_HEIGHT)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
