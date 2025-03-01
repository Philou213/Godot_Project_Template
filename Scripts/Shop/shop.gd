extends StaticBody2D

var is_player_in_zone : bool = false
@onready var shop_menu = $ShopMenu

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		is_player_in_zone = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		is_player_in_zone = false
		shop_menu.hide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Open_Shop") and is_player_in_zone:
		shop_menu.visible = !shop_menu.visible
