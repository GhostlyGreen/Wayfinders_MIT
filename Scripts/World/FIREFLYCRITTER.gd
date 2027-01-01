extends Node3D

@onready var target = get_node("/root/Forest/Player")
var turnspeed = 0.01

#func _physics_process(delta):
	# Rotate to face the target, keeping the UP vector aligned to Y
	#var sleptVector = lerp(global_position, target.global_position,turnspeed)
	#look_at(sleptVector, Vector3.UP)
