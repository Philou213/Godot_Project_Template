extends Node2D
class_name OreNode
@onready var sprite_2d: Sprite2D = $Sprite2D
const GEM = preload("res://Scenes/Ores/Gem.tscn")
var health := 5.0
var type : Ressources.ResourceType
var nb_of_contained_resources := 1
var required_pick_level := 0
var player : Player
var mining_indicator
var default_scale : Vector2

func _ready() -> void:
	player = get_tree().get_nodes_in_group("Player")[0]	
	mining_indicator = player.pickaxe.mining_indicator
	default_scale = Vector2(5,5)

func mine(damage : float) :
	var tween := create_tween()
	tween.tween_property(sprite_2d, "scale", default_scale * 1.15, 0.08)
	tween.parallel().tween_property(sprite_2d, "rotation_degrees", rotation_degrees + randf_range(-10,10), 0.08)
	tween.tween_property(sprite_2d, "scale", default_scale, 0.08)
	tween.parallel().tween_property(sprite_2d, "rotation_degrees", 0, 0.08)
	health -= damage
	
	var nb_of_gems_to_extract := randi_range(1, 4)
	for i in min(nb_of_gems_to_extract, nb_of_contained_resources):
		spawn_gem()
		nb_of_contained_resources -= 1
	
	if health <= 0 :
		queue_free()
		for i in nb_of_contained_resources :
			spawn_gem()
		return false
		
	return true

func spawn_gem():
		var gem := GEM.instantiate()
		gem.global_position = global_position
		gem.modulate = get_node("Accents").color
		gem.type = type
		gem.player = player
		get_parent().get_parent().add_child(gem)
	
