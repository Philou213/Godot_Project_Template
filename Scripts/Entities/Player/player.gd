extends CharacterBody2D
class_name Player

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var shape_cast_2d: ShapeCast2D = $ShapeCast2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var pickaxe: Pickaxe = $Pickaxe
@onready var inventory : Inventory = $Inventory

@export var SPEED: int = 15000
@export var pickaxe_offset: Vector2 = Vector2(40, 0) 

func _ready():
	print("Hello neighbor")

func _physics_process(delta: float):
	var direction = get_movement_direction()
	flip_sprite(direction.x)
	move(delta, direction)

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	rotate_pickaxe(mouse_pos)

func rotate_pickaxe(mouse_pos: Vector2):
	pickaxe.look_at(mouse_pos)
	pickaxe.rotation_degrees = fposmod(pickaxe.rotation_degrees, 360)
	pickaxe.get_node("Sprite2D").flip_v = pickaxe.rotation_degrees > 90 and pickaxe.rotation_degrees < 270


func move(delta: float, movement: Vector2):
	if movement != Vector2.ZERO:
		velocity = movement * SPEED * delta
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED * delta)

	move_and_slide()

func flip_sprite(horizontal_movement: float):
	if horizontal_movement < 0:
		sprite_2d.flip_h = true
	elif horizontal_movement > 0:
		sprite_2d.flip_h = false

func get_movement_direction() -> Vector2:
	return Input.get_vector("Left", "Right", "Up", "Down")
