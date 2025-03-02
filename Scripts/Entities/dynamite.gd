extends Node

@export var damage : float = 100
@export var detonationTime : float = 3
@onready var explosiveZone : Area2D = $ExplosiveZone
@onready var timer : Timer = $Timer

func _ready() -> void:
	timer.start(detonationTime)


func _on_timer_timeout() -> void:
	var overlapping_areas = explosiveZone.get_overlapping_bodies()
	for area in overlapping_areas:
		if area is OreNode:
			area.mine(damage)
	queue_free()
