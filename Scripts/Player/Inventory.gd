extends Node
class_name Inventory

var ressources : Dictionary

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialize_ressources()
	
func initialize_ressources():
	for ressource in Ressources.ResourceType:
		ressources[ressource] = 0
