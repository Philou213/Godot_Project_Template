class_name Ressources

enum ResourceType {
	RED,
	BLUE,
	GREEN,
	PINK,
	YELLOW,
	CYAN
}

const RESOURCE_COLORS: Dictionary = {
	ResourceType.RED: Color.RED,
	ResourceType.BLUE: Color.BLUE,
	ResourceType.GREEN: Color.GREEN,
	ResourceType.PINK: Color.MAGENTA,
	ResourceType.YELLOW: Color.YELLOW,
	ResourceType.CYAN: Color.CYAN,
}

static func get_color(resource_type: ResourceType) -> Color:
	return RESOURCE_COLORS.get(resource_type, Color.WHITE)
