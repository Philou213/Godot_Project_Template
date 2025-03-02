extends Control
@onready var animation = $AnimationPlayer
@onready var title = $SuperContainer/Label
@export var gameoverText = "You are lost. Forever..."
@export var winText = "You escaped the mine"
const FLOODLIGHTS = preload("res://Assets/Sounds/floodlights.mp3")
func _on_restart_pressed() -> void:
	SubSystemManager.get_scene_manager().load_game()

func _on_quit_pressed() -> void:
		SubSystemManager.get_scene_manager().load_main_menu()

signal ending_panel_visible

func _on_lantern_game_over() -> void:
	visible = true
	title.text = gameoverText
	SubSystemManager.get_music_manager().set_static_noise_volume(-80)
	SubSystemManager.get_sound_manager().play_sound(FLOODLIGHTS, 5)
	animation.play("fade_in")
	animation.seek(1, true)
	emit_signal("ending_panel_visible")

func _on_elevator_elevator_bought() -> void:
	visible = true
	title.text = winText
	animation.play("fade_in")
	emit_signal("ending_panel_visible")
