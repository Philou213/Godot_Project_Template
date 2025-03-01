extends Node2D

@onready var area_2d: Area2D = $Area2D

var health := 1.0
var resource : String #replace with resource enum
var nb_of_resource_given_per_hit := 1
var nb_of_resource_given_on_destroy := 10
