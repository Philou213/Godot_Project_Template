extends Node


func _on_restart_pressed() -> void:
	SubSystemManager.get_scene_manager().load_game()

func _on_quit_pressed() -> void:
		SubSystemManager.get_scene_manager().load_main_menu()
