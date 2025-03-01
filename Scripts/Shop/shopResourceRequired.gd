extends Node
class_name ShopResourceRequired

@onready var texture = $TextureRect
@onready var text = $Label
var resourceRequired : MiningResource

func set_resource(resource : MiningResource):
	resourceRequired = resource
	text.text = str(resourceRequired.amount)
	texture.modulate = Ressources.get_color(resource.resource_type)

func check_if_requirement_fullfill(resource : MiningResource) -> bool:
	if resource.amount >= resourceRequired.amount:
		text.modulate = Color.WHITE
		return true
	text.modulate = Color.RED
	return false

func update_amount(newAmount : int):
	text.text = str(newAmount)
