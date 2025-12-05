extends MarginContainer


var dragging := false
var drag_offset := Vector2.ZERO

func _ready() -> void:
	SceneReference.debug_menu = self
	$"..".set_h_grow_direction(Control.GROW_DIRECTION_BEGIN)
	SignalBus.turn_roll.connect(on_turn_roll)

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_pressed("tilde"):
		$"..".visible = not $"..".visible


func _on_button_pressed() -> void:
	if %Coordx.text and %Coordy.text:
		var x = int(%Coordx.text)
		var y = int(%Coordy.text)
		var cell = CellData.get_cell_by_coord(Vector2i(x,y))
		%DebugPrintout.text = str(cell)
		

func print_to_debug(data):
	%DebugPrintout.text = str(data)


func _on_pause_button_pressed() -> void:
	SignalBus.pause_unpause.emit()
	var button = $VBoxContainer/MarginContainer/VBoxContainer2/HBoxContainer/Button
	if button.text == "Pause":
		button.text = "Unpause"
	else:
		button.text = "Pause"


func on_turn_roll(current_turn:int):
	$VBoxContainer/MarginContainer/VBoxContainer2/HBoxContainer/Label2.text = str(current_turn)
