extends TextureButton
class_name ShadowTextureButton

@export var shadowOffset : Vector2 = Vector2(2,2)
@export var shadowSize : float = 1.02
var shadow : TextureRect

func _ready() -> void:
	pivot_offset = size /2.0
	add_shadow()

func _on_mouse_entered():
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2.ONE * 1.2, 1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)

func _on_mouse_exited():
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2.ONE * 1.0, 1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	change_shadow_texture()

func _on_toggled(_toggled_on: bool) -> void:
	SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/button_click.ogg"), -8, 1)
	focus_mode = FocusMode.FOCUS_NONE
	change_shadow_texture()

func add_shadow():
	shadow = TextureRect.new()
	shadow.texture = texture_normal
	shadow.z_index = -1
	shadow.modulate = Color(0, 0, 0, 1)  # Black
	shadow.position += shadowOffset
	shadow.scale *= shadowSize
	add_child(shadow)


func _on_button_down() -> void:
	change_shadow_texture(true)

func _on_button_up() -> void:
	change_shadow_texture()
	
func change_shadow_texture(is_button_down : bool = false) -> void:
	if texture_pressed != null:
		var should_use_pressed = (is_button_down and not button_pressed) or (not is_button_down and button_pressed)
		shadow.texture = texture_pressed if should_use_pressed else texture_normal
