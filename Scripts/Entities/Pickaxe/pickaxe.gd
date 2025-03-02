class_name Pickaxe
extends Area2D

@onready var mining_timer: Timer = $Timer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var mining_indicator: AnimatedSprite2D = $MiningIndicator
var pickaxe_level: int = 0
var pickaxe_damage := 1
var mining := false
var swinging := false
var map : TileMapLayer
var is_dead : bool = false
var is_in_shop : bool = false

func _ready() -> void:
	assign_map.call_deferred()
	setup_mining_indicator.call_deferred()
	
func upgrade_pickaxe(newPickaxe : PickaxeItem):
	pickaxe_level = newPickaxe.lvl
	pickaxe_damage = newPickaxe.damage
	sprite_2d.texture = newPickaxe.image

func setup_mining_indicator():
	var map := get_parent().get_parent().get_parent().get_node("Map")
	mining_indicator.reparent(map)
	mining_indicator.z_index = 0
	
func assign_map() :
	map = get_tree().get_nodes_in_group("Map")[0]
	
func _input(event: InputEvent) -> void:
	if is_dead or is_in_shop : return
	if event.is_action_pressed("Click") :
		mining = true
	elif event.is_action_released("Click") :
		mining = false
	
	if map : 
		var cell := get_cell_from_position(get_global_mouse_position())
		
		var ore_nodes = get_tree().get_nodes_in_group("OreNodes").filter(func (o) : return get_cell_from_position(o.global_position).is_equal_approx(get_cell_from_position(get_global_mouse_position())))
		var ore_node : OreNode
		if ore_nodes.size() > 0 : ore_node = ore_nodes[0]
		
		if (ore_node or map.get_cell_atlas_coords(cell) != Vector2i(-1,-1)) and map.to_global(map.map_to_local(cell)).distance_to(global_position) < 170 :
			mining_indicator.self_modulate.a = 1
			mining_indicator.global_position = map.to_global(map.map_to_local(get_cell_from_position(get_global_mouse_position())))
			mining_indicator.global_rotation = 0
		else :			
			mining_indicator.self_modulate.a = 0
			mining_indicator.frame = 0

func _process(delta: float) -> void:
	if mining_timer.is_stopped() and mining:
		mine()
		
func get_cell_from_position(position : Vector2) -> Vector2:
	return map.local_to_map(map.to_local(position + Vector2(16,16)))

func mine():
	var direction := -1 if sprite_2d.flip_v else 1
	var tween := create_tween()
	tween.tween_property(self, "rotation_degrees", rotation_degrees - (20 * direction), 0.2)
	tween.tween_property(self, "rotation_degrees", rotation_degrees + (80 * direction), 0.15)
	tween.finished.connect(increase_mining)
	var pitch = randf_range(0.8,0.9)
	SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/pickaxe_swish.wav"),-15,pitch)
	mining_timer.start()

func increase_mining() :
	if mining_indicator.self_modulate.a != 1 : return
	mining_indicator.get_node("CPUParticles2D").emitting = true

	var ore_nodes = get_tree().get_nodes_in_group("OreNodes").filter(func (o) : return get_cell_from_position(o.global_position).is_equal_approx(get_cell_from_position(mining_indicator.global_position)))
	var ore_node : OreNode
	if ore_nodes.size() > 0 : ore_node = ore_nodes[0]
	
	var pitch = randf_range(0.9,1)
	if ore_node :
		if ore_node.required_pick_level <= pickaxe_level : 
			mining_indicator.frame = 0
			SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/stoneMine.mp3"),-12,pitch)
			if !ore_node.mine(pickaxe_damage) :
				mining_indicator.self_modulate.a = 0
		else :
			SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/stoneMine.mp3"),-12,pitch + 1.0)
			
	else :
		SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/stoneMine.mp3"),-12,pitch)
		if mining_indicator.frame > 4 :
			mining_indicator.self_modulate.a = 0
			map.set_cells_terrain_connect([get_cell_from_position(mining_indicator.global_position)], 0, -1, false)
		mining_indicator.frame += pickaxe_damage
	


func _on_inventory_shop_is_in_shop(isTrue: bool) -> void:
	is_in_shop = isTrue

func _on_game_over_ending_panel_visible() -> void:
	is_dead = true
