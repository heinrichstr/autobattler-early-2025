extends SubViewportContainer

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_pressed("tilde"):
		visible = not visible
