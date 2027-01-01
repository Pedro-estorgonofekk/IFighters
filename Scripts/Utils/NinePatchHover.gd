extends NinePatchRect

func _on_button_focus_entered() -> void:
	self_modulate = Color(1, 0, 0, 1)

func _on_button_focus_exited() -> void:
	self_modulate = Color(1, 1, 1, 1)

func _on_button_pressed() -> void:
	pass # Replace with function body.
