extends TileMapLayer

const ORE_NODE = preload("res://Scenes/Ores/OreNode.tscn")
@export var noise_map : NoiseTexture2D
@export var exception_zones: Array[Rect2] = []
@export var ores_spawn_parameters : Array[OreSpawnParameters]
@onready var loading_screen: Sprite2D = $"../Player/Camera2D/CanvasLayer/LoadingScreen"
@onready var player: Player = $"../Player"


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
	#await set_cells_terrain_connect_chunked(cells_to_set)
	loading_screen.visible = false
	player.process_mode = Node.PROCESS_MODE_INHERIT
	var mining_indicator = get_tree().get_nodes_in_group("Player")[0].pickaxe.mining_indicator
	move_child(mining_indicator, get_child_count())

func set_cells_terrain_connect_chunked(cells: Array, chunk_size: int = 100):
	var total = cells.size()
	var total_chunks = int(ceil(total / float(chunk_size)))
	for chunk_index in range(total_chunks):
		var start = chunk_index * chunk_size
		var end = min(start + chunk_size, total)
		var chunk = cells.slice(start, end)
		
		set_cells_terrain_connect(chunk, 0, 0, true)
		
		var progress = float(chunk_index + 1) / float(total_chunks) * 100.0
		loading_screen.set_progress(progress)
		
		await get_tree().physics_frame

func generate_ores():
	var spawned_node_positions := []
	for parameters in ores_spawn_parameters:
		var blob_count = randi_range(parameters.min_number_of_blobs, parameters.max_number_of_blobs)
		for i in range(blob_count):
			var blob_position: Vector2i
			# Sample a candidate position uniformly from the square defined by max_distance.
			# Reject candidates whose Euclidean distance from the center is less than min_distance.
			while true:
				var candidate = Vector2i(
					randi_range(-parameters.max_distance_from_spawn, parameters.max_distance_from_spawn),
					randi_range(-parameters.max_distance_from_spawn, parameters.max_distance_from_spawn)
				)
				# Compare squared distances to avoid costly square roots.
				if candidate.x * candidate.x + candidate.y * candidate.y >= parameters.min_distance_from_spawn * parameters.min_distance_from_spawn:
					blob_position = candidate
					break
			
			# Use the original node-spawn logic (which offsets only in the positive direction).
			var node_count = randi_range(parameters.min_number_of_nodes_per_blob, parameters.max_number_of_nodes_per_blob)
			for j in range(node_count):
				var spawn_position: Vector2i = Vector2i()
				var distance_from_blob := 0
				while true:
					spawn_position = blob_position + Vector2i(
						randi_range(0, distance_from_blob),
						randi_range(0, distance_from_blob)
					)
					distance_from_blob += 1
					if not spawn_position in spawned_node_positions:
						break
					
				var node = ORE_NODE.instantiate()
				add_ore.call_deferred(node, parameters, spawn_position)
				spawned_node_positions.append(spawn_position)
				exception_zones.append(Rect2(spawn_position - Vector2i(1, 1), Vector2(2, 2)))
				
func add_ore(ore : OreNode, parameters : OreSpawnParameters, spawn_position : Vector2):
	add_child(ore)
	ore.global_scale = Vector2(1, 1)
	ore.get_node("Accents").color = Ressources.get_color(parameters.type)
	ore.required_pick_level = parameters.required_pick_level
	ore.health = parameters.health
	ore.type = parameters.type
	ore.nb_of_resource_given_on_destroy = parameters.nb_of_resource_given_on_destroy
	ore.nb_of_resource_given_per_hit = parameters.nb_of_resource_given_per_hit
	ore.global_position = to_global(map_to_local(spawn_position))


func destroy_radius(global_position: Vector2, radius: float):
	var local_position = to_local(global_position)  # Convert to local space
	var radius_in_tiles = (radius / scale.x) / 16  # Convert world radius to tile units

	# Convert local space position to map space position
	var map_position = local_to_map(local_position)

	# Define the bounding box in tile coordinates
	var start_cell = map_position - Vector2i(ceil(radius_in_tiles), ceil(radius_in_tiles))
	var end_cell = map_position + Vector2i(ceil(radius_in_tiles), ceil(radius_in_tiles))

	var cells_to_delete := []
	for x in range(start_cell.x, end_cell.x + 1):
		for y in range(start_cell.y, end_cell.y + 1):
			var cell = Vector2i(x, y)
			
			# Convert the cell back to local space for accurate distance comparison
			var cell_local_position = map_to_local(cell)

			# Use tile-space distances
			if cell_local_position.distance_to(local_position) <= radius:
				cells_to_delete.append(cell)

	set_cells_terrain_connect(cells_to_delete, 0, -1)
