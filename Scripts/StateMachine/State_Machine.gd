extends Node

@export var initial_state : IState

var current_state : IState
var states : Dictionary = {}

func _ready() -> void:
	#Add all states
	for child in get_children():
		if child is IState:
			states[child.name.to_lower()] = child
			child.Transitioned.connect(on_state_transition)
			
	#Start initial state
	if initial_state:
		initial_state.enter()
		current_state = initial_state

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)
		
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func on_state_transition(state, new_state_name):
	#Check if new state is the current state
	if state != current_state : return
	
	#Check if new state exists
	var new_state = states.get(new_state_name.to_lower())
	if !new_state : return
	
	#Transitioned
	if current_state: current_state.exit()
	new_state.enter()
	current_state = new_state
