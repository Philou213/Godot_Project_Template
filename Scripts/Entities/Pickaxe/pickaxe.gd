class_name Pickaxe
extends CharacterBody2D

@onready var mining_area: Area2D = $Area2D
@onready var mining_timer: Timer = $Timer
@export var pickaxe_level: int = 1

func mine():
	if mining_timer.is_stopped():
		mining_area.monitoring = true
		
		await get_tree().process_frame 
		
		for body in mining_area.get_overlapping_bodies():
			#A changer pour get le minerai
			if body.has_method("break_mineral") and body.mineral_level <= pickaxe_level:
				body.break_mineral()

		mining_area.monitoring = false
		mining_timer.start()
