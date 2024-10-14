extends Button

func _on_pressed():
	#Play SFX
	SubsystemManager.get_scene_manager().load_level("res://Scenes/Menu/MainMenu.tscn")
