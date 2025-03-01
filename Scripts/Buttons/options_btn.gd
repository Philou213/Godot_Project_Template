extends OptionButton

func _ready() -> void:
	var popup = get_popup()
	if popup:
		# Connect the mouse_entered signal of the popup to your method
		popup.mouse_entered.connect(_on_hovered)
		popup.mouse_exited.connect(_on_unhovered)

func _on_pressed() -> void:
	SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/button_click.ogg"), -8, 1)

func _on_item_selected(index: int) -> void:
	_on_pressed()

func _on_hovered():
	SubSystemManager.get_cursor_manager().set_mouse_cursor(CursorManager.CursorType.CLICK)

func _on_unhovered():
	SubSystemManager.get_cursor_manager().set_mouse_cursor(CursorManager.CursorType.NORMAL)
