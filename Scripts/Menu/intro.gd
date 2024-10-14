extends Node2D

func _process(_delta):
	if Input.is_action_just_pressed("skip_intro"):
		SubsystemManager.get_scene_manager().load_level("res://Scenes/Menu/MainMenu.tscn")

func _on_timer_timeout():
	SubsystemManager.get_scene_manager().load_level("res://Scenes/Menu/MainMenu.tscn")
