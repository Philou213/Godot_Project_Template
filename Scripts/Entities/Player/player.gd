class_name Player
extends CharacterBody2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var shape_cast_2d: ShapeCast2D = $ShapeCast2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var pickaxe: Pickaxe = $Sprite2D/Pickaxe
@export var SPEED: int = 500
@export var pickaxe_offset: Vector2 = Vector2(40, 0) 
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready():
	print("Hello neighbor")

func _physics_process(delta: float):
	var direction = get_movement_direction()
	flip_sprite(direction.x)
	move(delta, direction)

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	rotate_pickaxe(mouse_pos, delta)

func rotate_pickaxe(mouse_pos: Vector2, delta : float):
	if pickaxe.swinging : return
	pickaxe.rotation = lerp_angle(pickaxe.rotation, global_position.angle_to_point(mouse_pos), 10 * delta)
	pickaxe.rotation_degrees = fposmod(pickaxe.rotation_degrees, 360)
	pickaxe.get_node("Sprite2D").flip_v = pickaxe.rotation_degrees > 90 and pickaxe.rotation_degrees < 270

func move(delta: float, movement: Vector2):
	if movement != Vector2.ZERO:
		velocity = movement * SPEED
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
