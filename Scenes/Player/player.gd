extends CharacterBody2D

class_name Player


@export var gravity_force: float= 0.0



func _process(delta: float)-> void:
	gravity(delta)
	move_and_slide()


	
func gravity(delta: float)-> void:
	position.y += gravity_force * delta * 100
	
