extends CharacterBody2D
class_name Player

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var pickaxe: Pickaxe = $Sprite2D/Pickaxe
@onready var inventory : Inventory = $Inventory
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var lantern: Lantern = $Lantern

@export var SPEED: int = 750
@export var SPRINT_MULTIPLIER: float = 1.5  # Sprint speed is 1.5x normal speed
@export var STAMINA_MAX: float = 3.0  # Max stamina in seconds of sprint
@export var STAMINA_REGEN: float = 1.0  # Stamina regeneration rate per second

var current_stamina: float = STAMINA_MAX
var is_sprinting: bool = false

func _ready():
	get_tree().get_nodes_in_group("Player")[0]
	
func _physics_process(delta: float):
	var direction = get_movement_direction()
	flip_sprite(direction.x)
	move(delta, direction)

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	rotate_pickaxe(mouse_pos, delta)
	
	if !is_sprinting && current_stamina < STAMINA_MAX:
		current_stamina = min(current_stamina + STAMINA_REGEN * delta, STAMINA_MAX)

func rotate_pickaxe(mouse_pos: Vector2, delta : float):
	if pickaxe.swinging : return
	pickaxe.rotation = lerp_angle(pickaxe.rotation, global_position.angle_to_point(mouse_pos), 10 * delta)
	pickaxe.rotation_degrees = fposmod(pickaxe.rotation_degrees, 360)
	pickaxe.get_node("Sprite2D").flip_v = pickaxe.rotation_degrees > 90 and pickaxe.rotation_degrees < 270


func move(delta: float, movement: Vector2):
	is_sprinting = Input.is_action_pressed("Sprint") and current_stamina > 0

	var current_speed = SPEED * (SPRINT_MULTIPLIER if is_sprinting else 1)

	if is_sprinting:
		current_stamina -= delta

	if movement != Vector2.ZERO:
		velocity = movement * current_speed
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
