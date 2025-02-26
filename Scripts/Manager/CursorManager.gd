class_name CursorManager

enum CursorType {
	NORMAL,
	CLICK,
	FOCUS,
	DRAG,
}

static var cursor_textures: Dictionary = {
	CursorType.NORMAL: preload("res://Assets/Icons/pointer_a.svg"),
	CursorType.FOCUS: preload("res://Assets/Icons/hand_thin_small_open.svg"),
	CursorType.DRAG: preload("res://Assets/Icons/hand_thin_small_closed.svg"),
	CursorType.CLICK: preload("res://Assets/Icons/hand_thin_small_point.svg"),
}
		
static func init_mouse_cursors():
	Input.set_custom_mouse_cursor(cursor_textures[CursorType.NORMAL],Input.CURSOR_ARROW)
	Input.set_custom_mouse_cursor(cursor_textures[CursorType.CLICK],Input.CURSOR_POINTING_HAND)
	Input.set_custom_mouse_cursor(cursor_textures[CursorType.FOCUS],Input.CURSOR_MOVE)
	Input.set_custom_mouse_cursor(cursor_textures[CursorType.DRAG],Input.CURSOR_DRAG)

static func set_mouse_cursor(cursor_type: CursorType):
	if cursor_textures.has(cursor_type):
		Input.set_custom_mouse_cursor(cursor_textures[cursor_type])
	
