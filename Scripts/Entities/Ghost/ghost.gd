class_name Ghost
extends CharacterBody2D

var player: Player
var speed: float = 150.0

func _ready() -> void:
	player = get_tree().get_nodes_in_group("Player")[0]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _physics_process(delta: float):
	if player:
		moveTo(player)
	
func moveTo(player: Player):
	var direction = (player.global_position - global_position).normalized()
	velocity = direction * speed
	move_and_slide()
