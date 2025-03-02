extends StaticBody2D

var is_player_in_zone : bool = false
@onready var shop_menu = $ShopMenu

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		is_player_in_zone = true
		shop_menu.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		is_player_in_zone = false
		shop_menu.hide()
		shop_menu.visible = false
