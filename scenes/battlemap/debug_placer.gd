extends MeshInstance3D

var floor_plain

func _ready() -> void:
	floor_plain = $"../../FloorPlain"
	
	#printt("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~")
	#printt('at pos:', Vector2(position.x, position.z))
	#printt('normalized pos:', Vector2((position.x + (floor_plain.mesh.size.x / 2)) / floor_plain.mesh.size.x ,(position.z + (floor_plain.mesh.size.y / 2)) / floor_plain.mesh.size.x))
	#printt("max size:", floor_plain.max_height)
	#printt("final offset:", floor_plain.get_grid_height_at_world_pos(position))
	#printt("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~")

func _process(delta: float) -> void:
	position = lerp(position, Vector3(position.x, floor_plain.get_grid_height_at_world_pos(position), position.z), delta)
