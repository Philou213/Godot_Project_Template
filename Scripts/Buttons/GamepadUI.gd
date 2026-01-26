extends Control
class_name GamepadUI

var IsMouseControlled := true
var Inputs = []
var can_exit := true
var last_focus_control : Control
@export var FirstControl : Control

func _init():
	call_deferred("_initialize_inputs")
	
func _initialize_inputs():
	last_focus_control = FirstControl
	_get_focusable_children()
	_set_inputs_focus_mode(FOCUS_ALL)
	
func _input(event):
	if InputManager.is_input_disabled : return
	#var current_screen : Node2D = SceneManager.current_screen
	#if not current_screen or not current_screen.is_ancestor_of(self) : return
	#Mouse inputs
	if event is InputEventJoypadButton or event is InputEventJoypadMotion :
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	elif event is InputEventMouse :
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
	# Check if currently focused control is a TextEdit
	var focused_control = get_viewport().gui_get_focus_owner()
	if focused_control and focused_control is TextEdit:
		# User is typing in a TextEdit; skip focus changes to avoid interrupting input
		if event is InputEventKey : return
		
	if event is InputEventMouseMotion and event.relative.length() > 5 or event is InputEventMouseButton and (event.button_index != MOUSE_BUTTON_WHEEL_DOWN and event.button_index != MOUSE_BUTTON_WHEEL_UP):
		if (!IsMouseControlled):
			IsMouseControlled = true
			var lastControlFocused = get_viewport().gui_get_focus_owner()
			if lastControlFocused:
				last_focus_control = lastControlFocused
			get_viewport().gui_release_focus()
			
		var hovered_control = get_viewport().gui_get_hovered_control() 

		# Walk up the chain until we find a focusable control
		while hovered_control and hovered_control.focus_mode != Control.FOCUS_ALL:
			hovered_control = hovered_control.get_parent_control()

		if hovered_control :
			last_focus_control = hovered_control
			if hovered_control != focused_control:
				get_viewport().gui_release_focus()
			
			
	elif !event is InputEventMouseMotion:
		#First key input
		if IsMouseControlled:
			IsMouseControlled = false
			#Set focus on first control
			if last_focus_control:
				_disable_controls_focus_neighbors(last_focus_control)
				if last_focus_control.focus_mode != FOCUS_NONE:
					last_focus_control.grab_focus()
		#Second key input
		elif last_focus_control and last_focus_control.has_focus():
				#Allows inputs navigation
				_reset_controls_focus_neighbors(last_focus_control)
		if get_viewport().gui_get_focus_owner() == null :
			if last_focus_control:
				_disable_controls_focus_neighbors(last_focus_control)
				if last_focus_control.focus_mode != FOCUS_NONE:
					last_focus_control.grab_focus()
			
func _set_inputs_focus_mode(mode : Control.FocusMode):
	for input in Inputs:
		input.focus_mode = mode

#First input cannot navigate to others inputs
func _disable_controls_focus_neighbors(control : Control):
	control.focus_neighbor_bottom = control.get_path()
	control.focus_neighbor_top	 = control.get_path()
	control.focus_neighbor_left = control.get_path()
	control.focus_neighbor_right= control.get_path()

#Reset the neighbours to the automatics ones of Godot
func _reset_controls_focus_neighbors(control : Control):
	control.focus_neighbor_bottom = ""
	control.focus_neighbor_top	 = ""
	control.focus_neighbor_left = ""
	control.focus_neighbor_right = ""
	
func _get_focusable_children():
	var focusable_nodes = []
	_find_focusable_children(self, focusable_nodes)
	Inputs = focusable_nodes

func _find_focusable_children(node, focusable_nodes):
	var children = node.get_children()
	for child in children:
		
		if child is Control and not child.is_visible_in_tree():
			continue
			
		if child.is_in_group("IgnoreGamepadFocus"):
			continue
			
		if child.has_method("get_focus_mode") and (child is BaseButton or child is Range):
			focusable_nodes.append(child)
			
		_find_focusable_children(child, focusable_nodes)

func _on_tab_container_update_first_input(input: Control) -> void:
	FirstControl = input
	call_deferred("_initialize_inputs") # Refresh the focusable nodes for the new tab
