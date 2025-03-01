extends Resource
class_name MiningResourceContainer

@export var resourcesExport : Array[MiningResource] =[]
var ressources: Array[MiningResource] = [] 

func _init():
	self.ressources = resourcesExport.duplicate()

static func create(ressources : Array[MiningResource]):
	var instance = MiningResourceContainer.new()
	instance.ressources = ressources.duplicate()
	return instance
