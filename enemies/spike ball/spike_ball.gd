extends CharacterBody2D


const SPEED = 300.0

var dir : Vector2 = Vector2.RIGHT


func _physics_process(delta: float) -> void:
	velocity = dir * SPEED
	
	move_and_slide()
