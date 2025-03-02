extends Node2D

@export var damage : float = 1000
@export var detonationTime : float = 3
@onready var explosiveZone : Area2D = $ExplosiveZone
@onready var timer : Timer = $Timer
@onready var boom: CPUParticles2D = $Sprite2D/Boom
@onready var collision_shape_2d: CollisionShape2D = $ExplosiveZone/CollisionShape2D

func _ready() -> void:
	timer.start(detonationTime)
	var audio : AudioStream = preload("res://Assets/Sounds/fusing.mp3")
	var position = audio.get_length() - detonationTime
	SubSystemManager.get_sound_manager().play_sound(audio, -8, 1, position)

func _on_timer_timeout() -> void:
	SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/boom.mp3"), -8, 1)
	var overlapping_areas = explosiveZone.get_overlapping_bodies()
	for area in overlapping_areas:
		if area is OreNode:
			area.mine(damage)
			
	boom.finished.connect(func() : boom.queue_free())
	boom.reparent(get_parent())
	boom.emitting = true
	
	get_tree().get_nodes_in_group("Map")[0].destroy_radius(global_position, collision_shape_2d.shape.radius)
	
	queue_free()
