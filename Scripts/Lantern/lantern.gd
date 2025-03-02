class_name Lantern
extends Area2D

@onready var light: PointLight2D = $Light

@export var max_battery: float = 100.0  # Max battery capacity
@export var current_battery: float = 100.0  # Current battery level
@export var consumption_rate: float = 2.0  # Battery drain per second
@export var min_light_scale := Vector2(1,1)  # Minimum light intensity
@export var max_light_scale := Vector2(5,5) # Maximum light intensity
@export var recharge_rate: float = 5.0 #Battery recharge per seconde
@export var timeInDarkAlive : float = 5

var in_recharge_zone = false
var time_passed = 0.0
var time_passed_in_dark
var is_gameover = false
signal game_over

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
	if current_battery <= 95:
		time_passed_in_dark += delta
		if time_passed_in_dark >= timeInDarkAlive:
			emit_signal("game_over")
			is_gameover = true
	else: time_passed_in_dark = 0
	
	update_light()

	if time_passed >= 10.0:
		time_passed = 0.0 

func update_light():
	var battery_ratio = current_battery / max_battery
	var eased_ratio = ease(battery_ratio, 0.5)
	
	light.scale = min_light_scale.lerp(max_light_scale, battery_ratio)
	var cam := get_viewport().get_camera_2d()
	cam.zoom = Vector2(3,3).lerp(Vector2(1,1), eased_ratio)
	cam.get_node("Static").modulate.a = lerp(0.3, 0.0, battery_ratio + 0.5)
	

	

	
func lose_light(battery_lost: float):
	current_battery -= battery_lost
	max(current_battery, 0)
	update_light()
	
func upgrade_battery(newBattery: LanternBatteryItem):
	print(current_battery)
	print(recharge_rate)
	var battery_ratio = current_battery / max_battery
	var recharge_ratio = recharge_rate / max_battery

	max_battery = newBattery.battery
	current_battery = max_battery * battery_ratio
	recharge_rate = max_battery * recharge_ratio
	print(current_battery)
	print(recharge_rate)
	
func upgrade_range(newRange: LanternRangeItem):
	max_light_scale = Vector2(newRange.range,newRange.range)
