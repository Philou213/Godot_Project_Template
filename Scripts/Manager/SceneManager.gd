extends Node2D
class_name SceneManager

const GAME = preload("res://Scenes/Levels/Level_template.tscn")
const CREDITS = preload("res://Scenes/Menus/Credits.tscn")
const MAIN_MENU = preload("res://Scenes/Menus/MainMenu.tscn")
const SETTINGS = preload("res://Scenes/Menus/SettingsMenu.tscn")
var current_scene

func load_game() -> Node2D:
	var scene = load_scene(GAME)
	return scene
	
func load_main_menu() -> Node2D:
	var main_menu = load_scene(MAIN_MENU)
	return main_menu

func load_credits_menu() -> Node2D:
	var credits = load_scene(CREDITS)
	return credits
	
func load_settings_menu() -> Node2D:
	var settings = load_scene(SETTINGS)
	return settings
 
func load_scene(scene_resource : Resource):
	if current_scene != null:
		current_scene.queue_free()		
	var new_scene_instance = scene_resource.instantiate()
	get_tree().root.add_child(new_scene_instance)  # Add to scene tree
	current_scene = new_scene_instance

func reset_scene():
	var scene : Resource = load(get_tree().current_scene.scene_file_path)
	load_scene(scene)
	
func get_current_scene() -> Node:
	return get_tree().current_scene

func _init() -> void:
	RenderingServer.set_default_clear_color(Color.BLACK)

func  _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Fullscreen") :
		if DisplayServer.window_get_mode() != DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN :
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
		else :
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MAXIMIZED)
			
