extends TileMapLayer

const ORE_NODE = preload("res://Scenes/Ores/OreNode.tscn")
@export var noise_map : NoiseTexture2D
@export var exception_zones: Array[Rect2] = []
@export var ores_spawn_parameters : Array[OreSpawnParameters]
@onready var loading_screen: Sprite2D = $"../Player/Camera2D/LoadingScreen"


func _ready() -> void:
	loading_screen.visible = true
	loading_screen._on_timer_timeout()
	generate_ores()
	await generate_map()
	loading_screen.visible = false

func is_in_exception_zone(cell: Vector2) -> bool:
	for zone in exception_zones:
		if zone.has_point(cell):
			return true
	return false

func generate_map():
	clear()
	noise_map.noise.seed = randi_range(0, 999999)
	var cells_to_set = []

	for x in range(noise_map.width):
		for y in range(noise_map.height):
			if noise_map.noise.get_noise_2d(x,y) > 0.15:
				var cell = Vector2(
					x - noise_map.width / 2.0,
					y - noise_map.height / 2.0
				)
				if not is_in_exception_zone(cell):
					cells_to_set.append(cell)
		if x % 10 == 0 :
			await get_tree().physics_frame
			loading_screen.set_progress((float(x) / float(noise_map.width)) * 100.0)
	set_cells_terrain_connect(cells_to_set, 0, 0, true)
	loading_screen.visible = false

func generate_ores():
	var spawned_node_positions := []
	for parameters in ores_spawn_parameters:
		var blob_count = randi_range(parameters.min_number_of_blobs, parameters.max_number_of_blobs)
		for i in range(blob_count):
			var angle = randf_range(0, 2 * PI)
			var distance = randf_range(parameters.min_distance_from_spawn, parameters.max_distance_from_spawn)
			var blob_position = Vector2(cos(angle), sin(angle)) * distance
			var node_count = randi_range(parameters.min_number_of_nodes_per_blob, parameters.max_number_of_nodes_per_blob)
			for j in range(node_count):
				var spawn_position: Vector2 = Vector2()
				var valid_position = false
				var attempts = 0
				while not valid_position and attempts < 50:
					# Generate a candidate position relative to the blob
					spawn_position = blob_position + Vector2(randf() * 400, randf() * 400)
					valid_position = true
					# Check the candidate position against all previously spawned nodes
					for pos in spawned_node_positions:
						if spawn_position.distance_to(pos) < 200:
							valid_position = false
							break
					attempts += 1
				# Only spawn the node if a valid position was found
				if valid_position:
					var node = ORE_NODE.instantiate()
					node.get_node("Sprite2D").texture = parameters.sprite
					node.health = parameters.health
					node.nb_of_resource_given_on_destroy = parameters.nb_of_resource_given_on_destroy
					node.nb_of_resource_given_per_hit = parameters.nb_of_resource_given_per_hit
					get_tree().root.add_child.call_deferred(node)
					node.global_position = spawn_position
					spawned_node_positions.append(spawn_position)
					var map_position = local_to_map(to_local(node.global_position))
					exception_zones.append(Rect2(map_position - Vector2i(2, 2), Vector2(4, 4)))
				else:
					print("Warning: Could not find a valid spawn position for a node after many attempts.")
