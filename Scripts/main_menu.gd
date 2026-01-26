extends Node2D

func _ready() -> void:
	if get_tree().current_scene == self :
		SceneManager.load_main_menu.call_deferred()
		queue_free()
