extends IState
class_name IdleState

@export var wait_time : float = 5

func enter():
	wait_time = 5
	
func update(delta: float):
	if wait_time > 0:
		wait_time -= delta
		
	else: Transitioned.emit(self, "WanderState")
	
func physics_update(delta: float):
	pass
