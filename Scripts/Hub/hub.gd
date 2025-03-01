extends Area2D

func _ready():
	connect("area_entered", Callable(self, "_on_area_entered"))
	connect("area_exited", Callable(self, "_on_area_exited"))

func _on_area_entered(area):
	if area is Lantern:
		area.in_recharge_zone = true
		print("Entered zone")

func _on_area_exited(area):
	if area is Lantern:
		area.in_recharge_zone = false
		print("Exited zone")
