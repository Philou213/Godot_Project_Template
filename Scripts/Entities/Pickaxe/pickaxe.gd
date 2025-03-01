class_name Pickaxe
extends Area2D

@onready var mining_timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var pickaxe_level: int = 1
var mining := false


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Click") :
		mining = true
	elif event.is_action_released("Click") :
		mining = false
