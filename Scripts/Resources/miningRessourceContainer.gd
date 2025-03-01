extends Resource
class_name MiningResourceContainer

@export var ressources: Array[MiningResource] = [] 

func _init(ressources : Array[MiningResource]):
	self.ressources = ressources
