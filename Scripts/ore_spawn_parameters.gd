extends Resource
class_name OreSpawnParameters

@export_category("Type")
@export var ore_type : String #replace with ore enum
@export var sprite : Texture2D
@export_category("Spawning")
@export var min_distance_from_spawn := 0.0
@export var max_distance_from_spawn := 0.0
@export var min_number_of_blobs := 0
@export var max_number_of_blobs := 0
@export var min_number_of_nodes_per_blob := 0
@export var max_number_of_nodes_per_blob := 0
@export var min_number_of_random_rogue_blobs := 0
@export var max_number_of_random_rogue_blobs := 0
@export_category("Resources")
@export var health := 0
@export var nb_of_resource_given_per_hit := 0
@export var nb_of_resource_given_on_destroy := 0
