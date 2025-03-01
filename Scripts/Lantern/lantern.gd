class_name Lantern
extends PointLight2D

@export var max_battery: float = 100.0  # Max battery capacity
@export var current_battery: float = 100.0  # Current battery level
@export var consumption_rate: float = 2.0  # Battery drain per second
@export var min_light_strength: float = 0.2  # Minimum light strength
@export var max_light_strength: float = 1.0  # Maximum light strength
@export var max_light_range: float = 200.0  # Maximum light range
@export var min_light_range: float = 50.0  # Minimum light range


var time_passed = 0.0

func _process(delta):
	time_passed += delta
	if current_battery > 0:
		current_battery -= consumption_rate * delta
		current_battery = max(current_battery, 0)

	if time_passed >= 1.0:
		print("Battery: ", current_battery)
		time_passed = 0.0 
	
	#TODO light


func recharge(amount: float):
	current_battery = min(current_battery + amount, max_battery)
