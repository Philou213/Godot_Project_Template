extends Node2D
class_name OreNode

var health := 5.0
var resource : String #replace with resource enum
var nb_of_resource_given_per_hit := 1
var nb_of_resource_given_on_destroy := 10
var required_pick_level := 0
var player : Player
var mining_indicator

func _ready() -> void:
	player = get_tree().get_nodes_in_group("Player")[0]	
	mining_indicator = player.pickaxe.mining_indicator

func mine(damage : float) :
	health -= damage
	if health <= 0 :
		queue_free()
