extends Node3D
@onready var Player = get_node("/root/Forest/Player")
@onready var Prompt = get_node("/root/Forest/LanternPrompt")
func interact(): 
	queue_free()
	Prompt.PopUp()
	Player.zoneDetector.Checkpoint()
