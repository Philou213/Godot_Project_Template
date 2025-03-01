extends Control
class_name ShopItem

@onready var nameLabel = $Label

func set_item(name: String):
	nameLabel.text = name
		
