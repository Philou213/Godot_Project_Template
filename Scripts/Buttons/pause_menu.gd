extends Control
class_name PauseMenu

@onready var blur: ColorRect = $Blur
@onready var super_container: GamepadUI = $SuperContainer

var is_opened := false
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Pause") and get_parent().get_parent().is_visible_in_tree() and !get_parent().get_node("LoadingScreen").visible:
		toggle_pause_menu(!is_opened)

		
func toggle_pause_menu(toggled_on : bool):
	is_opened = toggled_on
	visible = toggled_on
	get_tree().paused = toggled_on


func _on_resume_pressed() -> void:
	if !is_opened : return
	toggle_pause_menu(false)


func _on_settings_pressed() -> void:
	if !is_opened : return
	toggle_pause_menu(false)
	SubSystemManager.get_scene_manager().load_settings_menu(true)


func _on_quit_pressed() -> void:
	if !is_opened : return
	toggle_pause_menu(false)
	SubSystemManager.get_scene_manager().load_main_menu()
