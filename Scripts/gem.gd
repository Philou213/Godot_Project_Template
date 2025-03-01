extends Area2D

var velocity := 0
var acceleration := 10000.0
var player : Player
var initial_target : Vector2
var type : Ressources.ResourceType
var follow_player := false

func _ready() -> void:
	initial_target = global_position + Vector2(randf_range(-200,200), randf_range(-200,200))
	var tween := create_tween()
	tween.tween_property(self, "global_position", initial_target, 0.5).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tween.finished.connect(func() : follow_player = true)
	
func _physics_process(delta: float) -> void:
	if follow_player :
		velocity += acceleration * delta
		global_position = global_position.move_toward(player.global_position, velocity * delta)

func _on_body_entered(body: Node2D) -> void:
	if body is Player and follow_player:
		var mining_resource := MiningResource.create(type, 1)
		body.inventory.add_ressource(mining_resource)
		body.get_node("RecentResourceNotifier").add(mining_resource)
		queue_free()


func _on_timer_timeout() -> void:
	var mining_resource := MiningResource.create(type, 1)
	player.inventory.add_ressource(mining_resource)
	player.get_node("RecentResourceNotifier").add(mining_resource)
	queue_free()
