extends Control

var mouse_down = false
var mouse_offset

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			mouse_down = true
			mouse_offset = get_global_mouse_position()
		elif event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			mouse_down = false
	elif event is InputEventMouseMotion:
		if mouse_down:
			$"../../../../..".global_position += event.relative
