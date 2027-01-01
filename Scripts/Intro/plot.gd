extends Control

@onready var Prompt = $CenterContainer/VBoxContainer/CenterContainer
@onready var Loading = $CenterContainer/VBoxContainer/prompt3

var has_been_started = false
func _process(delta):
	if !has_been_started:
		if Input.is_action_just_pressed("Test_Activate_Lanturn"):
			has_been_started = true
			Prompt.visible = false
			Loading.visible = true
			get_tree().change_scene_to_file("res://forest.tscn")  
