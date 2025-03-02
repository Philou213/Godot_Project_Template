extends StaticBody2D

var is_player_in_zone : bool = false
@onready var shop_menu = $ShopMenu

signal is_in_shop(isTrue : bool)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		is_player_in_zone = true
		shop_menu.visible = true
		emit_signal("is_in_shop", true)

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		is_player_in_zone = false
		shop_menu.visible = false
		emit_signal("is_in_shop", false)


func _on_inventory_ressources_updated(ressources: MiningResourceContainer) -> void:
	shop_menu.update_items()
