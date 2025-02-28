@tool
extends TileMapLayer

@export var noise_map : NoiseTexture2D :
	set(value) :
		noise_map = value
		generate_map()

func generate_map():
	clear()
