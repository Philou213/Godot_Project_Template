extends Node
class_name Inventory

var ressources : MiningResourceContainer

signal ressources_updated(ressources : MiningResourceContainer)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialize_ressources()
	
func initialize_ressources():
	var newRessources : Array[MiningResource]
	for ressource in Ressources.ResourceType.values():
		var mining_resource = MiningResource.create(ressource,1000)
		newRessources.append(mining_resource)
	ressources = MiningResourceContainer.create(newRessources)
		
func remove_ressources(ressourcesToRemove : MiningResourceContainer):
	for ressourceToRemove : MiningResource in ressourcesToRemove.resourcesExport:
		var resourceToModify = find_resource(ressourceToRemove.resource_type)
		if resourceToModify == null : return
		resourceToModify.amount -= ressourceToRemove.amount
	emit_signal("ressources_updated",ressources)
		
func add_ressource(resourceToAdd : MiningResource):
	var resourceToModify = find_resource(resourceToAdd.resource_type)
	if resourceToModify == null : return
	resourceToModify.amount += resourceToAdd.amount
	emit_signal("ressources_updated",ressources)

func find_resource(resourceToFind : Ressources.ResourceType) -> MiningResource:
	for resource in ressources.ressources:
		if resource.resource_type == resourceToFind:
			return resource
	return null
