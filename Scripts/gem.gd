extends Sprite2D

var velocity := -100
var acceleration := 200
var player : Player

func _process(delta: float) -> void:
	velocity += acceleration * delta
	player.global_position = (player.global_position - global_position).normalized() * velocity
