class_name Pickaxe
extends Area2D

@onready var mining_timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D
var pickaxe_level: int = 1
var mining := false
var swinging := false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Click") :
		mining = true
	elif event.is_action_released("Click") :
		mining = false

func _process(delta: float) -> void:
	if mining_timer.is_stopped() and mining:
		mine()
		
func mine():
	var direction := -1 if sprite_2d.flip_v else 1
	var tween := create_tween()
	tween.tween_property(self, "rotation_degrees", rotation_degrees - (20 * direction), 0.2)
	tween.tween_property(self, "rotation_degrees", rotation_degrees + (80 * direction), 0.15)
	mining_timer.start()
