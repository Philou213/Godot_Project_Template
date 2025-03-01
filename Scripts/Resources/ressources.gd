class_name Ressources

enum ResourceType {
	RED,
	BLUE,
	GREEN,
	PINK,
	YELLOW,
	ORANGE,
	CYAN
}

const RESOURCE_COLORS: Dictionary = {
	ResourceType.RED: Color.RED,
	ResourceType.BLUE: Color.BLUE,
	ResourceType.GREEN: Color.GREEN,
	ResourceType.PINK: Color.PINK,
	ResourceType.YELLOW: Color.YELLOW,
	ResourceType.ORANGE: Color.ORANGE,
	ResourceType.CYAN: Color.CYAN,
}

static func get_color(resource_type: ResourceType) -> Color:
	return RESOURCE_COLORS.get(resource_type, Color.WHITE)
