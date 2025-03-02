extends Sprite2D

@onready var timer : Timer = $Timer
@export var time : float = 2


func _on_timer_timeout() -> void:
	visible = false


func _on_visibility_changed() -> void:
	if visible:
		if timer.time_left > 0:
			timer.stop()
		timer.start(time)
