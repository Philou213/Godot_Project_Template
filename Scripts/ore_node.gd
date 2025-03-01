extends Node2D

var health := 1.0
var resource : String #replace with resource enum
var nb_of_resource_given_per_hit := 1
var nb_of_resource_given_on_destroy := 10
var required_pick_level := 0
var player : Player

func _ready() -> void:
	player = get_tree().get_nodes_in_group("Player")[0]	
