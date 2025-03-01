extends Control

@onready var itemsContainer = $ItemsContainer
@export var shopItemTemplate : PackedScene

func _ready() -> void:
	await get_tree().physics_frame
	get_player_inventory()
	

func get_player_inventory():
	var children = SubSystemManager.get_scene_manager().current_scene.get_children()
	for child in children:
		if child is Player:
			child.inventory.ressources_updated.connect(on_ressources_updated)

func on_ressources_updated(updated_ressources : MiningResourceContainer):
	for item : ShopItem in itemsContainer.get_children():
		item.check_if_can_buy(updated_ressources)
