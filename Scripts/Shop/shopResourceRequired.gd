extends Node
class_name ShopResourceRequired

@onready var texture = $TextureRect
@onready var text = $Label
var resourceRequired : MiningResource

func set_resource(resource : MiningResource):
	resourceRequired = resource
	text.text = str(resourceRequired.amount)
	texture.texture = Ressources.get_texture(resource.resource_type)

func check_if_requirement_fullfill(resource : MiningResource) -> bool:
	if resource.amount >= resourceRequired.amount:
		text.remove_theme_color_override("font_color")
		return true
	text.add_theme_color_override("font_color", Color.CRIMSON)
	return false
