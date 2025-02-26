extends Control
	
func _on_pressed() -> void:
	SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/button_click.ogg"), -8, 1)

func _on_item_selected(index: int) -> void:
	_on_pressed()
