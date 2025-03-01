extends Node
class_name ShopResourceRequired

@onready var texture = $TextureRect
@onready var text = $Label
var resourceRequired : MiningResource

func set_resource(resource : MiningResource):
	resourceRequired = resource
	text.text = str(resourceRequired.amount)
	texture.texture = Ressources.get_texture(resource.resource_type)
	update_resource_requirement()

func update_resource_requirement():
	pass
	#Change color depending if you got enough
