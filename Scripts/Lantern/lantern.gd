class_name Lantern
extends Area2D

@onready var light: PointLight2D = $Light
@onready var spawn_timer: Timer = Timer.new()

@export var max_battery: float = 100.0  # Max battery capacity
@export var current_battery: float = 100.0  # Current battery level
@export var consumption_rate: float = 2.0  # Battery drain per second
@export var min_light_scale := Vector2(1,1)  # Minimum light intensity
@export var max_light_scale := Vector2(5,5) # Maximum light intensity
@export var recharge_rate: float = 5.0 #Battery recharge per seconde
@export var timeInDarkAlive : float = 5

@export var ghost_scene: PackedScene = preload("res://Scenes/Ghost/Ghost.tscn") 
@export var ghost_spawn_threshold: float = 30.0  # Battery percentage at which ghosts spawn
@export var min_spawn_time: float = 3.0  # Minimum time between ghost spawns
@export var max_spawn_time: float = 7.0  # Maximum time between ghost spawns
@export var spawn_distance: float = 500.0  # Distance outside player's vision range

var player: Player
var in_recharge_zone = false
var time_passed = 0.0
var time_passed_in_dark
var is_gameover = false
signal game_over

func _ready():
	player = get_tree().get_nodes_in_group("Player")[0]
	add_child(spawn_timer)
	spawn_timer.connect("timeout", Callable(self, "_spawn_ghost"))

func _process(delta):
	if is_gameover : return
	time_passed += delta

	if in_recharge_zone:
		if current_battery < max_battery:
			current_battery += recharge_rate * delta
			current_battery = min(current_battery, max_battery)
	else:
		current_battery -= consumption_rate * delta
		current_battery = max(current_battery, 0)
		
	#Game over
	if current_battery == 0:
		time_passed_in_dark += delta
		if time_passed_in_dark >= timeInDarkAlive:
			emit_signal("game_over")
			is_gameover = true
	else: time_passed_in_dark = 0
	
	update_light()

	if time_passed >= 10.0:
		time_passed = 0.0 

	# Start or stop ghost spawning based on battery level
	if current_battery <= ghost_spawn_threshold and spawn_timer.is_stopped():
		_start_spawning()
	elif current_battery > ghost_spawn_threshold and !spawn_timer.is_stopped():
		_stop_spawning()

func _start_spawning():
	spawn_timer.start(randf_range(min_spawn_time, max_spawn_time))

func _stop_spawning():
	spawn_timer.stop()

func _spawn_ghost():
	if player:
		var ghost = ghost_scene.instantiate()
		get_parent().get_parent().add_child(ghost)

		# Spawn ghost outside player's vision range
		var angle = randf() * TAU
		var spawn_pos = player.global_position + Vector2.RIGHT.rotated(angle) * spawn_distance
		ghost.global_position = spawn_pos

		# Restart timer for next spawn
		spawn_timer.start(randf_range(min_spawn_time, max_spawn_time))
		
func lose_light(battery_lost: float):
	current_battery -= battery_lost
	max(current_battery, 0)
	update_light()
	
func update_light():
	var battery_ratio = current_battery / max_battery
	var eased_ratio = ease(battery_ratio, 0.5)
																																																																																																  
	light.scale = min_light_scale.lerp(max_light_scale, battery_ratio)
	var cam := get_viewport().get_camera_2d()
	if cam != null:
		cam.zoom = Vector2(3,3).lerp(Vector2(1,1), eased_ratio)
		cam.get_node("Static").modulate.a = lerp(0.3, 0.0, battery_ratio + 0.5)
		if battery_ratio >= 0 and !player.is_dead : SubSystemManager.get_music_manager().set_static_noise_volume(lerp(-12, -80, battery_ratio))
	
func upgrade_battery(newBattery: LanternBatteryItem):
	#print(current_battery)
	#print(recharge_rate)
	var battery_ratio = current_battery / max_battery
	var recharge_ratio = recharge_rate / max_battery

	max_battery = newBattery.battery
	current_battery = max_battery * battery_ratio
	recharge_rate = max_battery * recharge_ratio
	#print(current_battery)
	#print(recharge_rate)
	
func upgrade_range(newRange: LanternRangeItem):
	max_light_scale = Vector2(newRange.range,newRange.range)
