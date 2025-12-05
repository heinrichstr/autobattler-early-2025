extends Node2D

@onready var logic_tile_map : TileMapLayer = $LogicTileMap
@onready var owner_tile_map : TileMapLayer = $TileOwnerMap

@onready var cell_data = CellData.cell_data

var tile_map_dimensions: Vector2i


##functions
#get_tile_data_from_coords(coords: Vector2): 			Returns tile data from the tile map (just atlas and atlas coords for texture)
#CellData.get_cell_by_coord(requested_coord:Vector2i): 	Return actual tile data for game based on coords
#reset_cell_data(): 									Completely overwrite all cell data to defaults (empty cells). Default cell data exists on CellData singleton (default_cell_data)
#redraw_tilemap(): 										Writes the LogicTileMap based on cell status (overwrites all tiles), also rewrites entity list
#add_to_cell(entity, coords) -> bool: 					adds an entity to the CellData at the given coords. Also writes the status based on size. Returns false if no room
#remove_entity_from_cell(entity_id, coords): 			removes an entity from a cell, redraws the tilemap, and returns the entity
#does_entity_fit_on_tile(entity, coords) -> bool:		returns bool based on whether there's enough room on the tile for the entity
#move_entity(entity_id:int, coords_from:Vector2i,coords_to:Vector2i) -> bool:	moves an entity from one tile to another, returns false if it doesnt fit

func _ready() -> void:
	await get_tree().create_timer(1.0).timeout
	reset_cell_data()
	redraw_tilemap()
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,1))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 7, 1), Vector2i(2,2))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 9, 1), Vector2i(2,2))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 5, 1), Vector2i(2,3))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 3, 1), Vector2i(2,3))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,3))

	add_to_cell(CellData.generate_entity("dude2", 1, Vector2i.ZERO, 8, 1), Vector2i(2,4))
	add_to_cell(CellData.generate_entity("dude3", 1, Vector2i.ZERO, 6, 1), Vector2i(2,4))
	add_to_cell(CellData.generate_entity("dude4", 1, Vector2i.ZERO, 8, 1), Vector2i(2,4))
	add_to_cell(CellData.generate_entity("dude5", 1, Vector2i.ZERO, 8, 1), Vector2i(2,4))

	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,5))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 7, 1), Vector2i(2,5))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,5))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,5))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,5))

	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 3, 1), Vector2i(2,6))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,6))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,6))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,6))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,6))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 4, 1), Vector2i(2,6))

	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,7))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,7))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,7))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 7, 1), Vector2i(2,7))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,7))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,7))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 5, 1), Vector2i(2,7))

	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,8))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,8))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 2, 1), Vector2i(2,8))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,8))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,8))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 3, 1), Vector2i(2,8))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,8))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 6, 1), Vector2i(2,8))

	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,9))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,9))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 7, 1), Vector2i(2,9))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,9))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,9))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 3, 1), Vector2i(2,9))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,9))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,9))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 9, 1), Vector2i(2,9))

	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 9, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 11, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 13, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 8, 1), Vector2i(2,10))
	add_to_cell(CellData.generate_entity("dude7", 1, Vector2i.ZERO, 12, 1), Vector2i(2,10))
	
	add_to_cell(CellData.generate_entity("evil1", 1, Vector2i.ZERO, 12, 2), Vector2i(7,5))
	add_to_cell(CellData.generate_entity("evil1", 1, Vector2i.ZERO, 12, 2), Vector2i(7,5))
	add_to_cell(CellData.generate_entity("evil1", 1, Vector2i.ZERO, 12, 2), Vector2i(7,5))
	add_to_cell(CellData.generate_entity("evil1", 1, Vector2i.ZERO, 12, 2), Vector2i(7,5))
	add_to_cell(CellData.generate_entity("evil1", 1, Vector2i.ZERO, 12, 2), Vector2i(7,5))
	add_to_cell(CellData.generate_entity("evil1", 1, Vector2i.ZERO, 12, 2), Vector2i(7,5))


	
	await get_tree().create_timer(1.0).timeout
	%GridMap.redraw_3D_map(0)


func get_tile_data_from_coords(coords: Vector2):
	var tile_data = [logic_tile_map.get_cell_source_id(coords), logic_tile_map.get_cell_atlas_coords(coords)]
	return tile_data


func reset_cell_data():
	CellData.cell_data = []
	tile_map_dimensions = %GridMap.tile_dimensions
	var index = 0
	
	for i in tile_map_dimensions.x:
		for k in tile_map_dimensions.y:
			var new_cell = CellData.default_cell_template.duplicate(true)
			new_cell.coords = Vector2i(i,k)
			new_cell.index = index
			new_cell.tile_owner = 0
			index += 1
			CellData.cell_data.push_back(new_cell)


func redraw_tilemap():
	var entity_list = []
	for cell in CellData.cell_data:
		logic_tile_map.set_cell(cell.coords, 1, CellData.atlas_to_cell_status[cell.status])
		owner_tile_map.set_cell(cell.coords, 0, Vector2i(cell.tile_owner, 0))
		for entity in cell.entities:
			entity_list.push_back(entity)
	
	CellData.entity_list = entity_list


func redraw_cell(coords:Vector2i):
	var cell = CellData.get_cell_by_coord(coords)
	CellData.calculate_cell_status(cell.index)
	logic_tile_map.set_cell(cell.coords, 1, CellData.atlas_to_cell_status[cell.status])
	owner_tile_map.set_cell(cell.coords, 0, Vector2i(cell.tile_owner, 0))


func add_to_cell(entity, coords:Vector2i) -> bool:
	var cell = CellData.get_cell_by_coord(coords)
	if cell.current_size + entity.size <= cell.max_size:
		entity.coords = coords
		cell.entities.push_back(entity)
		cell.current_size += entity.size
		cell.tile_owner = entity.owner
		CellData.calculate_cell_status(cell.index)
		redraw_cell(coords)
		logic_tile_map.set_cell(cell.coords, 1, CellData.atlas_to_cell_status[cell.status])
		if CellData.get_entity_by_id(entity.id) == null:
			CellData.entity_list.push_back(entity)
		return true
	else:
		printt('failure to add cell to', cell.coords, 'of size', entity.size, 'tile size was already at', cell.current_size)
		return false


func remove_entity_from_cell(entity_id, coords):
	var cell = CellData.get_cell_by_coord(coords)
	var index = 0
	for entity in cell.entities:
		if entity.id == entity_id:
			cell.entities.remove_at(index)
			cell.current_size -= entity.size
			index += 1
			CellData.calculate_cell_status(cell.index)
			# redraw tile owner if empty
			if cell.entities.size() == 0:
				cell.tile_owner = 0
			redraw_cell(coords)
			return {"status": true, "entity": entity}
		index += 1
	return {"status": false}


func does_entity_fit_on_tile(entity, coords:Vector2i) -> bool:
	var cell = CellData.get_cell_by_coord(coords)
	if cell.max_size - cell.current_size >= entity.size:
		return true
	return false


func is_tile_owned_or_available(entity, coords) -> bool:
	var cell = CellData.get_cell_by_coord(coords)
	if cell.tile_owner == 0:
		return true
	elif entity.owner == cell.tile_owner:
		return true
	else:
		return false


func move_entity(entity_id:int, coords_from:Vector2i,coords_to:Vector2i) -> bool:
	var _from_cell = CellData.get_cell_by_coord(coords_from)
	var _to_cell = CellData.get_cell_by_coord(coords_to)
	var entity = CellData.get_entity_by_id(entity_id)
	
	if entity == null:
		printt('fail to grab entity', entity_id)
	
	var space_check = does_entity_fit_on_tile(entity, coords_to)
	var tile_check = is_tile_owned_or_available(entity, coords_to)
	
	if space_check and tile_check:
		remove_entity_from_cell(entity_id, coords_from)
		add_to_cell(entity, coords_to)
		%GridMap.move_sprite_mesh(coords_from, coords_to, entity_id)
		return true
	
	return false
