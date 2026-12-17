extends CharacterBody2D

class_name Player

var shot_str = 700.0

const GRAVITY = 680.0
const MAX_VEL_Y = 300
const MIN_VEL_Y = -100000000

func _ready() -> void:
	Gamestate.player = self

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		velocity.y = clampf(velocity.y, MIN_VEL_Y, MAX_VEL_Y)
	
	$GunPivot.rotation = (get_global_mouse_position() - global_position).angle()
	
	if Input.is_action_just_pressed("shoot"):
		var to_mouse : Vector2 = (get_global_mouse_position() - global_position).normalized()
		velocity -= shot_str * to_mouse
	
	move_and_slide()
