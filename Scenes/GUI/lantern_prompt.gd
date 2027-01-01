extends Control

var is_prompted = false

func _ready():
	is_prompted = false
	visible = false

func PopUp():
	is_prompted = true
	visible = true
	pass

func _process(delta):
	if is_prompted:
		if Input.is_action_just_pressed("Test_Activate_Lanturn"):
			visible = false
			queue_free()
