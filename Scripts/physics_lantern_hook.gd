extends RigidBody3D

@onready var target = get_node("/root/Forest/Player")

func _physics_process(delta):
	# Rotate to face the target, keeping the UP vector aligned to Y
	look_at(target.global_position, Vector3.UP)
