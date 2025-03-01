extends Control

@onready var itemsContainer = $ItemsContainer
@onready var resourcesContainer = $ResourcesContainer
@export var resourceTemplate : PackedScene

func _ready() -> void:
	await get_tree().physics_frame
	get_player_inventory()
	

func get_player_inventory():
	var children = SubSystemManager.get_scene_manager().current_scene.get_children()
	for child in children:
		if child is Player:
			child.inventory.ressources_updated.connect(on_ressources_updated)
			create_ressources(child.inventory.ressources)

func on_ressources_updated(updated_ressources : MiningResourceContainer):
	for item : ShopItem in itemsContainer.get_children():
		item.check_if_can_buy(updated_ressources)
	for resourceInfo : ShopResourceRequired in resourcesContainer.get_children():
		for playerResource in updated_ressources.ressources:
			if resourceInfo.resourceRequired.resource_type == playerResource.resource_type:
				resourceInfo.update_amount(playerResource.amount)
				break


func create_ressources(playerInventory : MiningResourceContainer):
	for resource in playerInventory.ressources:
		var newResScene : ShopResourceRequired = resourceTemplate.instantiate()
		newResScene.call_deferred("set_resource", resource)
		resourcesContainer.add_child(newResScene)
	
