extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "GG\nScore: " + str(Time.get_ticks_msec() - Gamestate.start_time)



func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://ui/start_menu.tscn")
