class_name Lantern
extends Area2D

@onready var light: PointLight2D = $Light

@export var max_battery: float = 100.0  # Max battery capacity
@export var current_battery: float = 100.0  # Current battery level
@export var consumption_rate: float = 2.0  # Battery drain per second
@export var min_light_strength: float = 0.2  # Minimum light intensity
@export var max_light_strength: float = 1.0  # Maximum light intensity
@export var min_light_range: float = 50.0  # Minimum light range (scale)
@export var max_light_range: float = 200.0  # Maximum light range (scale)
@export var recharge_rate: float = 5.0 #Battery recharge per seconde

var in_recharge_zone = false
var time_passed = 0.0

func _process(delta):
	time_passed += delta
	
	if in_recharge_zone:
		if current_battery < max_battery:
			current_battery += recharge_rate * delta
			current_battery = min(current_battery, 100)
	else:
		current_battery -= consumption_rate * delta
		current_battery = max(current_battery, 0)
	
	update_light()

	if time_passed >= 1.0:
		print("Battery: ", current_battery)
		time_passed = 0.0 

func update_light():
	var battery_ratio = current_battery / max_battery
	
	light.energy = lerp(min_light_strength, max_light_strength, battery_ratio)
	light.texture_scale = lerp(min_light_range, max_light_range, battery_ratio)
	
func lose_light(battery_lost: float):
	current_battery -= battery_lost
	max(current_battery, 0)
	update_light()
