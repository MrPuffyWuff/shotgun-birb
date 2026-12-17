extends CharacterBody2D


const SPEED = 600.0

var dir : Vector2 = Vector2.RIGHT


func _physics_process(delta: float) -> void:
	velocity = dir * SPEED
	
	dir = dir.lerp((Gamestate.player.global_position - global_position).normalized(), 0.5 * delta)
	
	move_and_slide()


func _on_hit_box_body_entered(body: Node2D) -> void:
	if body is Player:
		Gamestate.end_game()
