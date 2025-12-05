extends Node

var cell_data = []

var entity_list = []

var _next_id: int = 1

enum cell_status {
	EMPTY,
	LOW,
	MEDIUM,
	FULL
}

var atlas_to_cell_status = [
	Vector2i(0,0),
	Vector2i(3,0),
	Vector2i(2,0),
	Vector2i(1,0),
]

@export var default_cell_template = {
	"coords": Vector2(0,0),
	"max_size": 10,
	"current_size": 0,
	"entities": [],
	"status": cell_status.EMPTY,
	"index": 0,
	"tile_owner": 0
}


func generate_id() -> int:
	var id = _next_id
	_next_id += 1
	return id


func calculate_cell_status(cell_index:int):
	var cell = cell_data[cell_index]
	if cell.current_size == cell.max_size:
		cell_data[cell_index].status = CellData.cell_status.FULL
	elif cell.current_size > 5:
		cell_data[cell_index].status = CellData.cell_status.MEDIUM
	elif cell.current_size > 0:
		cell_data[cell_index].status = CellData.cell_status.LOW
	else:
		cell_data[cell_index].status = CellData.cell_status.EMPTY


func get_cell_by_coord(requested_coord:Vector2i):
	for cell in cell_data:
		if cell.coords.x == requested_coord.x and cell.coords.y == requested_coord.y:
			return cell


func get_entity_by_id(entity_id:int):
	for entity in entity_list:
		if entity.id == entity_id:
			return entity
	return null


func change_entity_mesh(entity_id:int, mesh):
	for entity in entity_list:
		if entity.id == entity_id:
			entity["mesh"] = mesh
			return true
	return false


func generate_entity(entity_name:String, size: int, coords:Vector2i,combat_speed:int, entity_owner:int):
	var entity = {
		"id": CellData.generate_id(), 
		"name":entity_name, 
		"owner": entity_owner,
		"size":size, 
		"coords": coords, 
		"combat_speed": combat_speed
	}
	entity_list.push_back(entity)
	SceneReference.gridmap.add_entity_sprite_to_cell(entity, coords, Vector2.ZERO)
	SceneReference.gridmap.rebalance_tile(coords)
	return entity
