extends Node2D

@onready var sprite_2d: Sprite2D = $Sprite2D

var fog_image: Image
var fog_texture: ImageTexture

func _ready() -> void:
	visible = true
	var width: int = 400
	var height: int = 400
	# Create a new image in RGBA8 format.
	fog_image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	# Fill the image with opaque black (representing full fog).
	fog_image.fill(Color(0, 0, 0, 1))
	
	# Create an ImageTexture from the image and assign it to the sprite.
	fog_texture = ImageTexture.create_from_image(fog_image)
	sprite_2d.texture = fog_texture

# global_pos is a position in global space; radius is in world units.
func reveal_area(global_pos: Vector2, radius: float) -> void:
	# Convert the global position to the sprite's local space.
	var local_pos: Vector2 = sprite_2d.to_local(global_pos)
	# Because Sprite2D is centered by default, shift from center-based local coordinates
	# to image space (top-left origin) by adding half the image size.
	var image_pos: Vector2 = local_pos + (fog_image.get_size() / 2.0)
	
	# Convert the radius from world units to image space units.
	# (Assumes uniform scaling; if sprite2d.scale.x != 1, then a world distance is scaled accordingly.)
	var local_radius: float = radius / sprite_2d.scale.x
	
	# Compute the bounding box of the area to clear.
	var x_start: int = max(0, int(image_pos.x - local_radius))
	var x_end: int = min(fog_image.get_width(), int(image_pos.x + local_radius))
	var y_start: int = max(0, int(image_pos.y - local_radius))
	var y_end: int = min(fog_image.get_height(), int(image_pos.y + local_radius))
	
	# Iterate over the bounding box and clear pixels within the radius.
	for x in range(x_start, x_end):
		for y in range(y_start, y_end):
			if image_pos.distance_to(Vector2(x, y)) < local_radius:
				fog_image.set_pixel(x, y, Color(0, 0, 0, 0))
	
	# Update the texture so the changes are displayed.
	fog_texture.update(fog_image)
