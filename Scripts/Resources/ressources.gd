class_name Ressources

enum ResourceType {
	IRON,
	GOLD,
	COAL
}

const RESOURCE_TEXTURES: Dictionary = {
	ResourceType.IRON: preload("res://Assets/Sprites/Resources/iron.png"),
	ResourceType.GOLD: preload("res://Assets/Sprites/Resources/gold.png"),
	ResourceType.COAL: preload("res://Assets/Sprites/Resources/coal.png"),
}

static func get_texture(resource_type: ResourceType) -> Texture2D:
	return RESOURCE_TEXTURES.get(resource_type, null)
