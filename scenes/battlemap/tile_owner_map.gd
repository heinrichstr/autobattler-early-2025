extends TileMapLayer

const NO_OWNER_TILE = Vector2i(0,0)
const PLAYER_BLUE_TILE = Vector2i(1,0)
const PLAYER_ORANGE_TILE = Vector2i(2,0)

var tiles = [NO_OWNER_TILE, PLAYER_BLUE_TILE, PLAYER_ORANGE_TILE]

func _ready() -> void:
	for cell in CellData.cell_data:
		var coords = cell.coords
		set_cell(coords, 0, NO_OWNER_TILE)


func change_owner(coords:Vector2i, tile_owner:int):
	set_cell(coords, 0, tiles[tile_owner])
