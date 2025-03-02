extends Sprite2D

@onready var timer : Timer = $Timer
@onready var label: Label = $Label

func _on_timer_timeout() -> void:
	visible = false
