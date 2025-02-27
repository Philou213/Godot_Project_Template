extends Node2D
class_name SceneManager

const GAME = preload("res://Scenes/Levels/Level_template.tscn")
const CREDITS = preload("res://Scenes/Menus/Credits.tscn")
const MAIN_MENU = preload("res://Scenes/Menus/MainMenu.tscn")
const SETTINGS = preload("res://Scenes/Menus/SettingsMenu.tscn")
var current_scene
@onready var transition_rect_animation = $TransitionRect/AnimationPlayer
@export var transition_speed = 2

func load_game() -> Node2D:
	var scene = await load_scene(GAME)
	return scene
	
func load_main_menu() -> Node2D:
	var main_menu = await load_scene(MAIN_MENU)
	return main_menu

func load_credits_menu() -> Node2D:
	var credits = await load_scene(CREDITS)
	return credits
	
func load_settings_menu() -> Node2D:
	var settings = await load_scene(SETTINGS)
	return settings
 
func load_scene(scene_resource : Resource):
	#Fade in
	fade_in()
	await transition_rect_animation.animation_finished
	
	#Load Scene
	if current_scene != null:
		current_scene.queue_free()		
	var new_scene_instance = scene_resource.instantiate()
	get_tree().root.add_child(new_scene_instance)  # Add to scene tree
	current_scene = new_scene_instance
	
	#Fade out
	fade_out()
	await transition_rect_animation.animation_finished

func reset_scene():
	var scene : Resource = load(get_tree().current_scene.scene_file_path)
	load_scene(scene)
	
func get_current_scene() -> Node:
	return get_tree().current_scene

func _init() -> void:
	RenderingServer.set_default_clear_color(Color.BLACK)
	
func fade_in():
	transition_rect_animation.play("fade_in", -1, transition_speed)
	
func fade_out():
	transition_rect_animation.play("fade_out",-1, transition_speed)

func  _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Fullscreen") :
		if DisplayServer.window_get_mode() != DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN :
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
		else :
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MAXIMIZED)
			
