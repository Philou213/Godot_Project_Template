extends Control
class_name ShopItem

@export var items : Array[Item]
@onready var nameLabel = $Label
@onready var description = $Description
@onready var img = $Img
@onready var ressources = $ResourcesRequired
var currentItemIndex : int = 0
var can_buy = false

var ShopResourceRequiredScene : PackedScene = preload("res://Scenes/Shop/ShopResourceRequired.tscn")

signal item_bought(itemBought : Item)

func _ready() -> void:
	set_content()
	await get_tree().physics_frame
	var children = SubSystemManager.get_scene_manager().current_scene.get_children()
	for child in children:
		if child is Player:
			connect("item_bought", Callable(child,"_on_item_bought"))
			await get_tree().physics_frame
			check_if_can_buy(child.inventory.ressources)
	
func find_resource(all_resources : MiningResourceContainer,resourceToFind : Ressources.ResourceType) -> MiningResource:
	for resource in all_resources.ressources:
		if resource.resource_type == resourceToFind:
			return resource
	return null
	
func check_if_can_buy(updated_ressources : MiningResourceContainer):
	var fullfilled = true
	for resourceRequired : ShopResourceRequired in ressources.get_children():
		var resourceToSend : MiningResource = find_resource(updated_ressources, resourceRequired.resourceRequired.resource_type)
		if resourceRequired.check_if_requirement_fullfill(resourceToSend) == false : fullfilled = false
	if modulate.a < 1 : fullfilled = false
	can_buy = fullfilled
	
func set_content():
	nameLabel.text = items[currentItemIndex].name
	img.texture = items[currentItemIndex].image
	description.text = items[currentItemIndex].description
	#Delete all resources
	for child in ressources.get_children():
		child.queue_free()
	#Add resources required
	if items[currentItemIndex].resourcesExport != null:
		for resourceRequired in items[currentItemIndex].resourcesExport.resourcesExport:
			var newResource : ShopResourceRequired = ShopResourceRequiredScene.instantiate()
			newResource.call_deferred("set_resource", resourceRequired)
			ressources.add_child(newResource)

func _on_pressed() -> void:
	check_if_can_buy(get_tree().get_nodes_in_group("Player")[0].inventory.ressources)
	if !can_buy : return
	SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/button_click.ogg"),-10, 0.6)
	create_tween().tween_property(self, "scale", Vector2(1.0, 1.0), 0)
	_on_mouse_entered()
	emit_signal("item_bought", items[currentItemIndex])
	get_better_item()

func get_better_item():
	if items.size() > 1:
		if currentItemIndex + 1 < items.size(): 
			currentItemIndex += 1
			set_content()
		else :
			modulate.a = 0.5
			scale = Vector2.ONE
	check_if_can_buy.call_deferred(get_tree().get_nodes_in_group("Player")[0].inventory.ressources)

func _on_mouse_entered() -> void:
	if modulate.a < 1 : return
	create_tween().tween_property(self, "scale", Vector2(1.1,1.1), 1.0).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)


func _on_mouse_exited() -> void:
	if modulate.a < 1 : return
	create_tween().tween_property(self, "scale", Vector2(1.0,1.0), 1.0).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
