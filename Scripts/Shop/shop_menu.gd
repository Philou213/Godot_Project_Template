extends Control

func _on_visibility_changed() -> void:
	if visible :
		open.call_deferred.call_deferred.call_deferred()
		
func open():
	var buttons := get_children()
	for button in buttons :
		var og_position = button.position
		button.position = Vector2(700, 200)
		button.scale = Vector2(0.0,0.0)
		var tween := create_tween()
		tween.tween_property(button, "position", og_position, 2).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(button, "scale", Vector2.ONE, 1).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	
