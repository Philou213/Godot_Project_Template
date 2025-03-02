extends Sprite2D

@onready var ressources: HFlowContainer = $Prompt/Ressources
@export var required_resources : MiningResourceContainer
const SHOP_RESOURCE_REQUIRED = preload("res://Scenes/Shop/ShopResourceRequired.tscn")
var can_buy := false
var is_bought := false
signal elevator_bought

func _ready() -> void:
	set_content.call_deferred()
	await get_tree().physics_frame
	await get_tree().physics_frame
	check_if_can_buy.call_deferred(get_tree().get_nodes_in_group("Player")[0].inventory.ressources)
	
func set_content():
	for child in ressources.get_children():
		child.queue_free()
		
	for resourceRequired in required_resources.resourcesExport:
		var newResource : ShopResourceRequired = SHOP_RESOURCE_REQUIRED.instantiate()
		newResource.call_deferred("set_resource", resourceRequired)
		ressources.add_child(newResource)

func check_if_can_buy(updated_ressources : MiningResourceContainer):
	var fullfilled = true
	for resourceRequired : ShopResourceRequired in ressources.get_children():
		var resourceToSend : MiningResource = find_resource(updated_ressources, resourceRequired.resourceRequired.resource_type)
		if resourceRequired.check_if_requirement_fullfill(resourceToSend) == false : fullfilled = false
	if modulate.a < 1 : fullfilled = false
	can_buy = fullfilled
	
func find_resource(all_resources : MiningResourceContainer,resourceToFind : Ressources.ResourceType) -> MiningResource:
	for resource in all_resources.ressources:
		if resource.resource_type == resourceToFind:
			return resource
	return null
	
func _input(event: InputEvent) -> void:
	if is_bought : return
	if event.is_action_pressed("Open_Shop"):
		if can_buy:
			emit_signal("elevator_bought")
	

func _on_prompt_visibility_changed() -> void:
	if ressources.get_parent().visible == true:
		check_if_can_buy.call_deferred(get_tree().get_nodes_in_group("Player")[0].inventory.ressources)
