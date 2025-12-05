extends Node

var event_log = []

var move_event = {
	"type": "move_event",
	"entity_id": 0,
	"from_coords": Vector2i.ZERO,
	"to_coords": Vector2i.ZERO,
}

var spawn_event = {
	"type": "move_event",
	"entity": 0,
	"coords": Vector2i.ZERO,
}
