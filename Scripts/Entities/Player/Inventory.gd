extends Node
class_name Inventory

var ressources : Dictionary

signal ressources_updated(ressources)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialize_ressources()
	
func initialize_ressources():
	for ressource in Ressources.ResourceType:
		ressources[ressource] = 0
		
func remove_ressources(ressourcesToRemove : MiningResourceContainer):
	for ressourceToRemove in ressourcesToRemove.ressources:
		ressources[ressourceToRemove.resource_type] -= ressourceToRemove.amount
	emit_signal("ressources_updated",ressources)
		
func add_ressource(resourceToAdd : MiningResource):
	ressources[resourceToAdd.resourceType] += resourceToAdd.amount
	emit_signal("ressources_updated",ressources)
