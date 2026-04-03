extends Button
class_name InputRemapButton

@export var action: String
@export var action_event_index: int = 0

func _ready():
	toggle_mode = true
	_toggled(false)
	
func _toggled(toggled_on: bool):
	print("Toggled:", toggled_on)
	if !action or !InputMap.has_action(action):
		return
	
	if toggled_on:
		text = "Awaiting Input!"
		disabled = true #so we can use space
		return
	
	if action_event_index >= InputMap.action_get_events(action).size():
		text = "Unassigned!"
	
	var input = InputMap.action_get_events(action)[action_event_index]
	if input is InputEventJoypadButton:
		text = "Button " + str(input.button_index)
	elif InputEventKey:
		if input.physical_keycode != 0:
			text = OS.get_keycode_string(input.physical_keycode)
		else:
			text = OS.get_keycode_string(input.keycode)
	pass

func _unhandled_input(event: InputEvent) -> void:
	if !InputMap.has_action(action) or !is_pressed():
		return
		
	if event.is_pressed() and (event is InputEventKey or event is InputEventJoypadButton):
		var action_events_list = InputMap.action_get_events(action)
		if action_event_index < action_events_list.size():
			InputMap.action_erase_event(action, action_events_list[action_event_index])
		
		printt(action, event)
		InputMap.action_add_event(action, event)
		action_event_index = InputMap.action_get_events(action).size() - 1
		button_pressed = false
		disabled = false #so we can use space
		#release_focus()
		
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		button_pressed = false
		disabled = false #so we can use space
		#release_focus()


func _on_toggled(toggled_on: bool) -> void:
	_toggled(toggled_on)
	pass # Replace with function body.


func _on_pressed() -> void:
	_toggled(true)
	pass # Replace with function body.
