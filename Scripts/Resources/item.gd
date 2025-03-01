extends Resource
class_name Item

@export var name : String
@export var description : String
@export var image : Texture
@export var resourcesExport : MiningResourceContainer
var resources : MiningResourceContainer

func _init():
	if resourcesExport != null:
		resources = resourcesExport.duplicate()
