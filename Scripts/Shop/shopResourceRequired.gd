extends Node
class_name ShopResourceRequired

@onready var texture = $TextureRect
@onready var text = $Label
var resourceRequired : ResourceRequired

func set_resource(resource : ResourceRequired):
	resourceRequired = resource
	text.text = str(resourceRequired.amount)
	texture.texture = Ressources.get_texture(resource.resource_type)
