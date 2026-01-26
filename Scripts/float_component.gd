extends Node
class_name FloatComponent

@export var vertical_speed : float = 0.5
@export var vertical_intensity : float = 10.0
@export var horizontal_speed : float = 0.5
@export var horizontal_intensity : float = 7

var float_origin := Vector2.ZERO
var last_position := Vector2.ZERO
var parent
var rand

func _ready() -> void:
	parent = get_parent()
	rand = randf() * 150
	set_start_position.call_deferred()

func set_start_position():
	float_origin = parent.position
	last_position = parent.position

func _process(_delta):
	if parent.position != last_position : 
		float_origin = float_origin + (parent.position - last_position)
	var new_pos : Vector2 = float_origin + Vector2(cos(Time.get_unix_time_from_system() * horizontal_speed + rand) * horizontal_intensity, sin(Time.get_unix_time_from_system() + rand * vertical_speed) * vertical_intensity)
	parent.position = new_pos
	last_position = parent.position
