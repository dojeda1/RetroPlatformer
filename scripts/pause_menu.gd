extends MarginContainer

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if get_tree().paused:
			play()
		else:
			pause()
		
func pause():
	get_tree().paused = true
	show()
	%RemapButtonJump.grab_focus()
	
func play():
	get_tree().paused = false
	hide()
