extends CharacterBody2D
class_name Player

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var pickaxe: Pickaxe = $Sprite2D/Pickaxe
@onready var inventory : Inventory = $Inventory
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var lantern: Lantern = $Lantern
@onready var fog_manager: Node2D = $"../FogManager"

@export var SPEED: int = 750

func _physics_process(delta: float):
	var direction = get_movement_direction()
	flip_sprite(direction.x)
	move(delta, direction)

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	rotate_pickaxe(mouse_pos, delta)
	fog_manager.reveal_area(global_position, 10)
func rotate_pickaxe(mouse_pos: Vector2, delta : float):
	if pickaxe.swinging : return
	pickaxe.rotation = lerp_angle(pickaxe.rotation, global_position.angle_to_point(mouse_pos), 10 * delta)
	pickaxe.rotation_degrees = fposmod(pickaxe.rotation_degrees, 360)
	pickaxe.get_node("Sprite2D").flip_v = pickaxe.rotation_degrees > 90 and pickaxe.rotation_degrees < 270


func move(delta: float, movement: Vector2):
	if movement != Vector2.ZERO:
		velocity = movement * SPEED
		var pitch = randf_range(0.9,1)
		SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/walk.ogg"),-8,pitch,0,true)
		animation_player.play("Walk")
	else:
		animation_player.play("RESET")
		velocity = velocity.move_toward(Vector2.ZERO, SPEED * 4 * delta)

	move_and_slide()

func flip_sprite(horizontal_movement: float):
	if horizontal_movement < 0:
		sprite_2d.flip_h = true
	elif horizontal_movement > 0:
		sprite_2d.flip_h = false

func get_movement_direction() -> Vector2:
	return Input.get_vector("Left", "Right", "Up", "Down")
