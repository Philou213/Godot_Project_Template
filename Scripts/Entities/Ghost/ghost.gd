class_name Ghost
extends Area2D

var player: Player
var speed: float = 150.0
var damage: float = 5.0

func _ready() -> void:
	connect("body_entered", Callable(self, "_on_body_entered"))
	player = get_tree().get_nodes_in_group("Player")[0]


func _process(delta: float) -> void:
	pass


func _physics_process(delta: float):
	if player:
		moveTo(player, delta)
	
func moveTo(player: Player, delta: float):
	global_position = global_position.move_toward(player.global_position, speed * delta)
	
func _on_body_entered(body):
	if body is Player:
		var lantern: Lantern = body.get_node("Lantern")
		lantern.lose_light(damage)
		
		queue_free()
	
