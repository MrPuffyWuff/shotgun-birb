extends Node

var player : CharacterBody2D

var start_time : float = 0

func end_game():
	get_tree().change_scene_to_file("res://ui/end_menu.tscn")
