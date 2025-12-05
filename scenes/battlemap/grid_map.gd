extends Node3D

@onready var floor_node = $"../FloorPlain"
@export var tile_dimensions : Vector2i
@export var overall_size : Vector2

var tile_size:float

var ticks = 0.0



var cell_offsets = []

func _ready() -> void:
	SceneReference.gridmap = self
	tile_size = overall_size.x / tile_dimensions.x
	cell_offsets = [
		[],
		[Vector2(0,0)],
		[Vector2(0,tile_size/4), Vector2(0, -tile_size/4)],
		[Vector2(tile_size/4,tile_size/4), Vector2(tile_size/4, -tile_size/4),Vector2(-tile_size/4,0)],
		[Vector2(tile_size/4,tile_size/4), Vector2(-tile_size/4, -tile_size/4),Vector2(-tile_size/4,tile_size/4), Vector2(tile_size/4, -tile_size/4)],
		[Vector2(tile_size/4,tile_size/4), Vector2(tile_size/4,0), Vector2(tile_size/4,-tile_size/4), Vector2(-tile_size/4,tile_size/4), Vector2(-tile_size/4,-tile_size/4)],
		[Vector2(tile_size/4,tile_size/4), Vector2(tile_size/4,0), Vector2(tile_size/4,-tile_size/4), Vector2(-tile_size/4,tile_size/4), Vector2(-tile_size/4,0), Vector2(-tile_size/4,-tile_size/4)],
		[Vector2(tile_size/4,tile_size/4), Vector2(tile_size/4,0), Vector2(tile_size/4,-tile_size/4), Vector2(0,tile_size/4), Vector2(0,0), Vector2(0,-tile_size/4), Vector2(-tile_size/4,0)],
		[Vector2(tile_size/4,tile_size/4), Vector2(tile_size/4,0), Vector2(tile_size/4,-tile_size/4), Vector2(0,tile_size/4), Vector2(0,0), Vector2(0,-tile_size/4), Vector2(-tile_size/4,tile_size/4),Vector2(-tile_size/4,-tile_size/4)],
		[Vector2(tile_size/4,tile_size/4), Vector2(tile_size/4,0), Vector2(tile_size/4,-tile_size/4), Vector2(0,tile_size/4), Vector2(0,0), Vector2(0,-tile_size/4), Vector2(-tile_size/4,tile_size/4), Vector2(-tile_size/4,0), Vector2(-tile_size/4,-tile_size/4)],
		[Vector2(tile_size/4,tile_size/4), Vector2(tile_size/4,0), Vector2(tile_size/4,-tile_size/4), Vector2(0,tile_size/3), Vector2(0,tile_size/9), Vector2(0,-tile_size/9), Vector2(0,-tile_size/3), Vector2(-tile_size/4,tile_size/4), Vector2(-tile_size/4,0), Vector2(-tile_size/4,-tile_size/4)]
	]
	
	#create the grid
	var array_mesh = generate_grid_plane(overall_size.y, overall_size.x, tile_dimensions.y, tile_dimensions.x)
	project_grid_onto_mesh(array_mesh)
	$MeshInstance3D.mesh = array_mesh
	#SignalBus.turn_roll.connect(redraw_3D_map)


#func _process(delta: float) -> void:
	##change this to turn based in the future
	#ticks += delta
	#if ticks >= 2.0:
		#print('redraw')
		#ticks = 0.0
		#redraw_3D_map()
	#


func generate_grid_plane(size_x: float, size_z: float, div_x: int, div_z: int) -> ArrayMesh:
	var mesh := ArrayMesh.new()
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_LINES)

	var half_x := size_x / 2.0
	var half_z := size_z / 2.0

	var step_x := size_x / float(div_x)
	var step_z := size_z / float(div_z)

	# --- Horizontal lines (parallel to X, stepping in Z) ---
	for z_i in range(div_z + 1):
		var z := -half_z + z_i * step_z
		for x_i in range(div_x):
			var x0 := -half_x + x_i * step_x
			var x1 := x0 + step_x
			st.add_vertex(Vector3(x0, 0, z))
			st.add_vertex(Vector3(x1, 0, z))

	# --- Vertical lines (parallel to Z, stepping in X) ---
	for x_i in range(div_x + 1):
		var x := -half_x + x_i * step_x
		for z_i in range(div_z):
			var z0 := -half_z + z_i * step_z
			var z1 := z0 + step_z
			st.add_vertex(Vector3(x, 0, z0))
			st.add_vertex(Vector3(x, 0, z1))

	st.commit(mesh)
	return mesh


## Takes an ArrayMesh and bends it to the FloorPlain
func project_grid_onto_mesh(grid_mesh: ArrayMesh):
	var arrays = grid_mesh.surface_get_arrays(0)
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	
	# Loop through all the vertices and change the Y position to match the terrain
	for i in range(vertices.size()):
		vertices[i] = Vector3(vertices[i].x, vertices[i].y + floor_node.get_grid_height_at_world_pos(vertices[i]), vertices[i].z)
	
	arrays[Mesh.ARRAY_VERTEX] = vertices
	
	# Clear existing surface
	grid_mesh.clear_surfaces()
	
	# Re-add surface
	grid_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, arrays)


func get_world_pos_from_coords(coords:Vector2i) -> Vector3:
	var cell_position = Vector3.ZERO
	cell_position.z = (-1 * (overall_size.x / 2)) + (coords.x * tile_size) + (tile_size / 2)
	cell_position.x = (overall_size.y / 2) - (coords.y * tile_size) - (tile_size / 2)
	cell_position.y = floor_node.get_grid_height_at_world_pos(Vector3(cell_position.x, 0, cell_position.z))
	return cell_position


func add_entity_sprite_to_cell(entity, coords:Vector2i, offset:Vector2):
	printt('redrawing entity', entity.id)
	var mesh = SceneReference.battlemap.debug_mesh.duplicate()
	var world_pos = get_world_pos_from_coords(coords)
	mesh.position = world_pos
	#update the position based on where it should be in the tile
	mesh.position.x += offset.y
	mesh.position.z += offset.x
	#set the height of the spot on the tile plus half the texture height
	mesh.position.y = floor_node.get_grid_height_at_world_pos(mesh.position) + ((mesh.texture.get_size().y * mesh.pixel_size) / 2)
	mesh.get_node("Label3D").text = str(entity.id)
	mesh.entity_id = entity.id
	CellData.change_entity_mesh(entity.id, mesh)
	$"../Entities".add_child(mesh)


func remove_entity_sprite_from_cell(entity_id:int, _coords:Vector2i):
	for mesh in $"../Entities".get_children():
		if mesh.id == entity_id:
			mesh.queue_free()


func redraw_3D_map(_current_turn):
	for mesh in $"../Entities".get_children():
		mesh.queue_free()
	for cell in CellData.cell_data:
		var entity_count_in_cell = cell.entities.size()
		if entity_count_in_cell > 0:
			var index = 0
			for entity in cell.entities:
				add_entity_sprite_to_cell(entity, entity.coords, cell_offsets[entity_count_in_cell][index])
				index += 1


func move_sprite_mesh(coords_from:Vector2i, coords_to:Vector2i, entity_id:int):
	var entity = CellData.get_entity_by_id(entity_id)
	var world_coords = get_world_pos_from_coords(coords_to)
	var mesh = entity.mesh
	world_coords.y = floor_node.get_grid_height_at_world_pos(mesh.position) + ((mesh.texture.get_size().y * mesh.pixel_size) / 2)
	#printt('request to move sprite mesh from', coords_from, 'to', coords_to, 'id', entity_id, 'pos', world_coords, 'comp', entity.mesh.position)
	#await move_to(mesh,world_coords)
	rebalance_tile(coords_from)
	rebalance_tile(coords_to)


func move_to(mesh, target: Vector3, duration := 0.25):
	#printt('actual move to', target, 'from', mesh.position)
	var tween = create_tween()
	tween.tween_property(mesh, "position", target, duration)
	await tween.finished
	tween.kill()
	return true


func rebalance_tile(coords:Vector2i):
	var cell = CellData.get_cell_by_coord(coords)
	#printt('rebalancing tile', cell, coords)
	var entity_count_in_cell = cell.entities.size()
	var world_pos = get_world_pos_from_coords(coords)
	var index = 0
	for entity in cell.entities:
		var offset = cell_offsets[entity_count_in_cell][index]
		var new_pos = world_pos
		#update the position based on where it should be in the tile
		new_pos.x += offset.y
		new_pos.z += offset.x
		#set the height of the spot on the tile plus half the texture height
		new_pos.y = floor_node.get_grid_height_at_world_pos(new_pos) + ((entity.mesh.texture.get_size().y * entity.mesh.pixel_size) / 2)
		move_to(entity.mesh, new_pos)
		index += 1
