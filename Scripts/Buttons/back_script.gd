extends ShadowTextureButton

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel") :
		_on_pressed()
		pressed.emit()


func _on_pressed() -> void:
	SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/button_click.ogg"), -8, 1)
	focus_mode = FocusMode.FOCUS_NONE
