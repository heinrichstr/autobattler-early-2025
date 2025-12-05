extends TileMapLayer

var mouse_active = false


#get tile on click and print to debug
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		print('click')
		var mouse_pos_local = get_local_mouse_position()
		var tile_map_coords = local_to_map(mouse_pos_local)
		SceneReference.debug_menu.print_to_debug(CellData.get_cell_by_coord(tile_map_coords))
	
	if event is InputEventMouseMotion:
		if mouse_active:
			var global_mouse_pos: Vector2 = get_global_mouse_position()
			var local_mouse_pos: Vector2 = to_local(global_mouse_pos)
			var tile_coords: Vector2i = local_to_map(local_mouse_pos)
			$"../Sprite2D".position = tile_coords * 64 + Vector2i(32,32)
			$"../Sprite2D".visible = true


func _on_area_2d_mouse_entered() -> void:
	mouse_active = true


func _on_area_2d_mouse_exited() -> void:
	mouse_active = false
	$"../Sprite2D".visible = false
