extends Node3D

@onready var debug_mesh = $Debug
@onready var tile_map = $"ViewportClickThru/2DView/TileMaps"

var timer: float = 0.0
var current_turn: int = 0
var paused: bool = true



func _ready() -> void:
	SceneReference.battlemap = self
	SignalBus.pause_unpause.connect(on_pause_unpause)
	SignalBus.turn_roll.connect(on_turn_roll)

func _process(delta: float) -> void:
	if not paused:
		timer += delta
	
	if timer > 5.0:
		timer = 0
		current_turn += 1
		printt('turn roll', current_turn)
		SignalBus.emit_signal("turn_roll", current_turn) 


func on_pause_unpause():
	paused = not paused


func on_turn_roll(_current_turn:= 0):
	process_turn()


func process_turn():
	var sorted_by_speed_entities = CellData.entity_list.duplicate()
	sorted_by_speed_entities.sort_custom(func(a,b):
		return a["combat_speed"] > b["combat_speed"]
	)
	var index = 0
	for entity in sorted_by_speed_entities:
		if entity.owner == 1:
			tile_map.move_entity(entity.id, CellData.get_entity_by_id(entity.id).coords, CellData.get_entity_by_id(entity.id).coords + Vector2i(1,0))
		else:
			tile_map.move_entity(entity.id, CellData.get_entity_by_id(entity.id).coords, CellData.get_entity_by_id(entity.id).coords + Vector2i(-1,0))
		%AiLogic.process_turn_for_entity(entity)
		#await get_tree().create_timer(0.05).timeout
		index += 1
