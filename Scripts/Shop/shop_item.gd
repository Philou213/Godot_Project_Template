extends Control
class_name ShopItem

@export var itemResource : Item
@onready var nameLabel = $Label
@onready var description = $Description
@onready var img = $Img
@onready var ressources = $ResourcesRequired

var ShopResourceRequiredScene : PackedScene = preload("res://Scenes/Shop/ShopResourceRequired.tscn")

func _ready() -> void:
	set_content()

func set_item(item: Item):
	itemResource = item
	set_content()
		
func set_content():
	nameLabel.text = itemResource.name
	img.texture = itemResource.image
	description.text = itemResource.description
	#Delete all resources
	for child in ressources.get_children():
		child.queue_free()
	#Add resources required
	if itemResource.resources != null:
		for resourceRequired in itemResource.resources.ressources:
			var newResource : ShopResourceRequired = ShopResourceRequiredScene.instantiate()
			newResource.call_deferred("set_resource", resourceRequired)
			ressources.add_child(newResource)

func _on_pressed() -> void:
	#Check if can buy
	#Give item to player
	get_better_item()

func get_better_item():
	if itemResource is PickaxeItem:
		get_next_item_of_type()


func get_next_item_of_type():
	var items : Array = []
	var folder_path = "res://Resources/"
	var dir_access = DirAccess.open(folder_path)
	
	# Check if directory opened successfully
	if dir_access != null:
		dir_access.list_dir_begin()
		var file_name = dir_access.get_next()
		while file_name != "":
			if file_name.ends_with(".tres"):
				var resource = load(folder_path + file_name)
				if resource is PickaxeItem:
					items.append(resource)
				# Move to the next file
			file_name = dir_access.get_next()
		dir_access.list_dir_end()
			
	for item in items:
		if item.lvl == itemResource.lvl + 1:
			set_item(item)
			return
			
	#Set to no item
