extends Node2D
var can_exit := true

func _ready() -> void:
	if get_tree().current_scene == self :
		SubSystemManager.get_scene_manager().load_credits_menu.call_deferred(Vector2.ZERO)
		queue_free()

func _on_back_pressed() -> void:
	if can_exit and await SubSystemManager.get_scene_manager().load_main_menu() :
		can_exit = false
