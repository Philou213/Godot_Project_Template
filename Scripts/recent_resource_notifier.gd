extends Label

@onready var gem: Sprite2D = $Gem
@onready var timer: Timer = $Dissapear
var last_collected_type : Ressources.ResourceType
var recent_collected_amount := 0
var dissapear_tween : Tween
func _ready() -> void:
	visible = true
	modulate.a = 0

func add(resource : MiningResource) :
	if dissapear_tween : dissapear_tween.kill()
	modulate.a = 1
	timer.start()
	
	if last_collected_type != resource.resource_type :
		recent_collected_amount = resource.amount
	else :
		recent_collected_amount += resource.amount
	
	var big_tween := create_tween()
	big_tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.1)
	big_tween.tween_property(self, "scale", Vector2(1, 1), 0.1)
	gem.modulate = Ressources.get_color(resource.resource_type)
	last_collected_type = resource.resource_type
	text = "+" + str(recent_collected_amount)

func _on_dissapear_timeout() -> void:
	dissapear_tween = create_tween()
	dissapear_tween.tween_property(self, "modulate:a", 0, 1.0)
	dissapear_tween.finished.connect(func() : recent_collected_amount = 0)
