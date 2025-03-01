extends Resource
class_name MiningResource

@export var resource_type: Ressources.ResourceType
@export var amount: int

static func create(resource_type: Ressources.ResourceType, amount: int) -> MiningResource:
	var instance = MiningResource.new()
	instance.resource_type = resource_type
	instance.amount = amount
	return instance
