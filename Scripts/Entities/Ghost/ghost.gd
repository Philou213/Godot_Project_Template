class_name Ghost
extends Area2D

var player: Player
var speed: float = 150.0
var damage: float = 5.0
var lifetime: float = 10.0

var timer: Timer

func _ready() -> void:
	if not timer:
		timer = Timer.new()
		add_child(timer)
	
	timer.timeout.connect(_on_timeout)
	
	timer.wait_time = lifetime
	timer.start()
	
	connect("body_entered", Callable(self, "_on_body_entered"))
	
	player = get_tree().get_nodes_in_group("Player")[0]

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float):
	if player:
		moveTo(player, delta)
		if player.lantern.is_gameover:
			dead()
	
func moveTo(player: Player, delta: float):
	global_position = global_position.move_toward(player.global_position, speed * delta)
	
func _on_body_entered(body):
	if body is Player:
		var lantern: Lantern = body.get_node("Lantern")
		lantern.lose_light(damage)
		SubSystemManager.get_sound_manager().play_sound(preload("res://Assets/Sounds/playerHit.ogg"),2)
		
		dead()
	
func _on_timeout():
	dead()
	
func dead():
	visible = false
	var audio_player: AudioStreamPlayer2D = get_node_or_null("AudioStreamPlayer2D")
	
	if audio_player:
		var tween := get_tree().create_tween()
		tween.tween_property(audio_player, "volume_db", -20, 0.5) # Fade out over 0.5 seconds
		tween.parallel().tween_property(self, "modulate:a", 0, 0.5)
		tween.finished.connect(queue_free) # Wait until fade-out is done before freeing
	else:
		queue_free()
