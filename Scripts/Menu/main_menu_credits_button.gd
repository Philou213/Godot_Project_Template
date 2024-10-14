extends Button


func _on_pressed():
	#Add SFX
	SubsystemManager.get_scene_manager().load_level("res://Scenes/Menu/Credits.tscn")
