extends Control
@onready var animation = $AnimationPlayer
@onready var title = $SuperContainer/Label
@export var gameoverText = "Game over"
@export var winText = "You escaped the mine"

func _on_restart_pressed() -> void:
	SubSystemManager.get_scene_manager().load_game()

func _on_quit_pressed() -> void:
		SubSystemManager.get_scene_manager().load_main_menu()


func _on_lantern_game_over() -> void:
	visible = true
	title.text = gameoverText
	animation.play("fade_in")
	
func _on_win():
	visible = true
	title.text = winText
	animation.play("fade_in")
