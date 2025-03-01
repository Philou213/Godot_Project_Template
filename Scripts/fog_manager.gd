extends Node2D

@export var fog_sprite: Sprite2D  # The sprite or ColorRect that holds the fog shader
@export var fog_resolution: Vector2i = Vector2i(128, 128)  # Resolution of the fog texture
@export var world_size: Vector2 = Vector2(1024, 1024)  # Size of the world
@export var reveal_radius: int = 8  # Radius of revealed areas

var fog_texture: ImageTexture
var fog_image: Image

func _ready():
	# Create a blank black image for the fog
	fog_image = Image.create(fog_resolution.x, fog_resolution.y, false, Image.FORMAT_L8)
	fog_image.fill(Color.BLACK)  # Start with full fog

	# Convert to a texture
	fog_texture = ImageTexture.create_from_image(fog_image)

	# Assign the texture to the fog sprite
	fog_sprite.texture = fog_texture

	# Ensure the shader has the correct texture assigned
	if fog_sprite.material and fog_sprite.material is ShaderMaterial:
		fog_sprite.material.set_shader_parameter("fog_texture", fog_texture)

func reveal_area(world_position: Vector2, radius: int):
	# Convert world position to texture coordinates
	var tex_pos = (world_position / world_size) * Vector2(fog_resolution)
	var tex_center = Vector2i(tex_pos.round())

	# Reveal pixels in a circular area
	for x in range(-radius, radius + 1):
		for y in range(-radius, radius + 1):
			var pixel_pos = tex_center + Vector2i(x, y)
			if pixel_pos.x >= 0 and pixel_pos.y >= 0 and pixel_pos.x < fog_resolution.x and pixel_pos.y < fog_resolution.y:
				if pixel_pos.distance_to(tex_center) <= radius:
					fog_image.set_pixel(pixel_pos.x, pixel_pos.y, Color.WHITE)  # Reveal area

	# Update the texture
	fog_texture.update(fog_image)

	# Update the shader parameter again after modifying the texture
	if fog_sprite.material and fog_sprite.material is ShaderMaterial:
		fog_sprite.material.set_shader_parameter("fog_texture", fog_texture)
