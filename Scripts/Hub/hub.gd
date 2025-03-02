extends Area2D
@onready var prompt: Node2D = $Elevator/Prompt
@onready var tutorial: Node2D = $Tutorial

func _ready():
	connect("area_entered", Callable(self, "_on_area_entered"))
	connect("area_exited", Callable(self, "_on_area_exited"))

func _on_area_entered(area):
	if area is Lantern:
		area.in_recharge_zone = true
	if area is Ghost :
		area.dead()

func _on_area_exited(area):
	if area is Lantern:
		area.in_recharge_zone = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player :
		prompt.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	prompt.visible = false

func _on_body_exited(body: Node2D) -> void:
	if body is Player :
		body.arrow.visible = true
		tutorial.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body is Player :
		body.arrow.visible = false
