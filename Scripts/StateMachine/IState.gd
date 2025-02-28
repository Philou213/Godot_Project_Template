extends Node
class_name IState

signal Transitioned

#Copy all functions in the new state
func enter():
	push_error("Method 'enter' must be implemented")
	
func exit():
	push_error("Method 'exit' must be implemented")
	
func update(_delta: float):
	push_error("Method 'update' must be implemented")
	
func physics_update(_delta: float):
	push_error("Method 'physics_update' must be implemented")

#For transition
#Transitioned.emit(self,"NameOfTheStateNode")
