extends CharacterBody2D
class_name Player

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var pickaxe: Pickaxe = $Sprite2D/Pickaxe
@onready var inventory : Inventory = $Inventory
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var lantern: Lantern = $Lantern
@onready var stamina_cooldown: Timer = $Stamina_Cooldown
@onready var stamina_bar: Sprite2D = $StaminaBar
@onready var fog_manager: Node2D = $"../FogManager"

@export var SPEED: int = 750
@export var SPRINT_MULTIPLIER: float = 1.5  # Sprint speed is 1.5x normal speed
@export var STAMINA_CONSUMPTION: float = 1.0 #Stamina consumption per second
@export var STAMINA_MAX: float = 3.0  # Max stamina in seconds of sprint
@export var STAMINA_REGEN: float = 1.0  # Stamina regeneration rate per second

var current_stamina: float = STAMINA_MAX
var is_sprinting: bool = false
var is_recovering: bool = false

func _ready():
	pass

func _physics_process(delta: float):
	var direction = get_movement_direction()
	flip_sprite(direction.x)
	move(delta, direction)
	if direction != Vector2.ZERO : fog_manager.reveal_area(global_position, 750 * (lantern.current_battery / lantern.max_battery))

func _process(delta: float) -> void:
	is_sprinting = Input.is_action_pressed("Sprint") && current_stamina > 0
	var mouse_pos = get_global_mouse_position()
	rotate_pickaxe(mouse_pos, delta)
	
	if !is_sprinting && current_stamina < STAMINA_MAX && stamina_cooldown.is_stopped() && !is_recovering:
		stamina_cooldown.start()
	
	#Regen
	if is_recovering:
		if current_stamina < STAMINA_MAX:
			current_stamina = min(current_stamina + STAMINA_REGEN * delta, STAMINA_MAX)
		else:
			is_recovering = false
	
	#Update stamina bar
	stamina_bar.scale.x = current_stamina / STAMINA_MAX
	stamina_bar.visible = current_stamina < STAMINA_MAX

func rotate_pickaxe(mouse_pos: Vector2, delta : float):
	if pickaxe.swinging : return
	pickaxe.rotation = lerp_angle(pickaxe.rotation, global_position.angle_to_point(mouse_pos), 10 * delta)
	pickaxe.rotation_degrees = fposmod(pickaxe.rotation_degrees, 360)
	pickaxe.get_node("Sprite2D").flip_v = pickaxe.rotation_degrees > 90 and pickaxe.rotation_degrees < 270


func move(delta: float, movement: Vector2):
	var current_speed = SPEED

	if movement != Vector2.ZERO:
		if is_sprinting:
				current_stamina -= delta * STAMINA_CONSUMPTION
				current_stamina = max(current_stamina, 0)
				current_speed = SPEED * SPRINT_MULTIPLIER
				is_recovering = false
		
		velocity = movement * current_speed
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


func _on_stamina_cooldown_timeout() -> void:
	is_recovering = true
	
func _on_item_bought(itemBought : Item):
	if itemBought is PickaxeItem:
		pickaxe.upgrade_pickaxe(itemBought)
