extends Control

var player_inventory
@onready var itemsContainer = $ItemsContainer
@export var shopItemTemplate : PackedScene

func _ready() -> void:
	get_player_inventory()
	add_items()
			
func get_player_inventory():
	var children = get_tree().current_scene.get_children()
	for child in children:
		if child is Player:
			player_inventory = child.inventory


func _on_visibility_changed() -> void:
	if visible:
		pass

func add_items():
	for item in Items.items:
		var shop_item = shopItemTemplate.instantiate()
		itemsContainer.add_child(shop_item)
		shop_item.call_deferred("set_item",item)
