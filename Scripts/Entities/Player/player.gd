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
@onready var item_chosen : Sprite2D = $ItemChosen
@onready var arrow_container: Node2D = $ArrowContainer
@onready var arrow: Sprite2D = $ArrowContainer/Arrow

@export var SPEED: int = 750
@export var SPRINT_MULTIPLIER: float = 1.5  # Sprint speed is 1.5x normal speed
@export var STAMINA_CONSUMPTION: float = 1.0 #Stamina consumption per second
@export var STAMINA_MAX: float = 3.0  # Max stamina in seconds of sprint
@export var STAMINA_REGEN: float = 1.0  # Stamina regeneration rate per second

@export var throw_force : float = 500

var nb_flares : int = 5
var nb_dynamites : int = 10

var current_item_chosen : int = 1
var items_dict : Dictionary = {
	1 : preload("res://Scenes/throwables/flare.tscn"),
	2 : preload("res://Scenes/throwables/dynamite.tscn")
}

var current_stamina: float = STAMINA_MAX
var is_sprinting: bool = false
var is_recovering: bool = false
var is_dead:bool = false

func _ready():
	fog_manager.reveal_area.call_deferred(global_position, lantern.light.scale.x * 200 * (lantern.current_battery / lantern.max_battery))
	get_node("Camera2D").enabled = false
	await get_tree().physics_frame
	await get_tree().physics_frame
	get_node("Camera2D").enabled = true

func _physics_process(delta: float):
	if is_dead : return
	var direction = get_movement_direction()
	flip_sprite(direction.x)
	move(delta, direction)
	if direction != Vector2.ZERO : fog_manager.reveal_area(global_position, lantern.light.scale.x * 200 * (lantern.current_battery / lantern.max_battery))

func _process(delta: float) -> void:
	if is_dead : return
	if Input.is_action_just_pressed("change_item_down"):
		current_item_chosen = max(current_item_chosen - 1, 1)
		show_item()
	if Input.is_action_just_pressed("change_item_up"):
		current_item_chosen = min(current_item_chosen + 1, items_dict.size())
		show_item()
	if Input.is_action_just_pressed("secondary_click"):
		match current_item_chosen:
			1: throw_flare()
			2: throw_dynamite()
		show_item()
	
	is_sprinting = Input.is_action_pressed("Sprint") && current_stamina > 0
	var mouse_pos = get_global_mouse_position()
	rotate_pickaxe(mouse_pos, delta)
	update_arrow()
	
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

func update_arrow():
	var camera = get_viewport().get_camera_2d()
	if camera:
		arrow.position.x = 200.0 / camera.zoom.x
		
		#print(arrow.position.x)
		
	var angle = global_position.angle_to_point(Vector2.ZERO)
	arrow_container.rotation = angle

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

func throw_flare():
	if nb_flares > 0:
		var instance : RigidBody2D = items_dict[1].instantiate()
		get_parent().add_child(instance)
		
		var throw_direction = Vector2.RIGHT.rotated(pickaxe.rotation)
		instance.global_position = global_position + throw_direction * 100
		instance.global_rotation = global_rotation
		
		instance.apply_impulse(throw_direction * throw_force)
		
		nb_flares -= 1
		
func throw_dynamite():
	if nb_dynamites > 0:
		var instance : RigidBody2D = items_dict[2].instantiate()
		get_parent().add_child(instance)
		
		var throw_direction = Vector2.RIGHT.rotated(pickaxe.rotation)
		instance.global_position = global_position + throw_direction * 100
		instance.global_rotation = global_rotation
		
		instance.apply_impulse(throw_direction * throw_force)
		
		nb_dynamites -= 1
	

func _on_stamina_cooldown_timeout() -> void:
	is_recovering = true
	
func _on_item_bought(itemBought : Item):
	if itemBought is PickaxeItem:
		pickaxe.upgrade_pickaxe(itemBought)
	elif itemBought is LanternBatteryItem:
		lantern.upgrade_battery(itemBought)
	elif itemBought is LanternRangeItem:
		lantern.upgrade_range(itemBought)
	elif itemBought is FlareItem:
		nb_flares += 1
		current_item_chosen = 1
		show_item()
	elif itemBought is DynamiteItem:
		nb_dynamites += 1
		current_item_chosen = 2
		show_item()
	remove_resources(itemBought)
	
func remove_resources(itemBought : Item):
	inventory.remove_ressources(itemBought.resourcesExport)
		
func show_item():
	var item = items_dict[current_item_chosen].instantiate()
	var sprite = item.find_child("Sprite2D")
	if sprite != null:
		item_chosen.texture = sprite.texture
		item_chosen.label.text = "X " + (str(nb_flares) if current_item_chosen == 1 else str(nb_dynamites))
		item_chosen.visible = true
		item_chosen.timer.start()
	item.queue_free()


func _on_game_over_ending_panel_visible() -> void:
	is_dead = true
