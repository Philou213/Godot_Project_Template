extends Node2D
var can_exit := true

func _on_back_pressed() -> void:
	if can_exit and await SubSystemManager.get_scene_manager().load_main_menu() :
		can_exit = false
