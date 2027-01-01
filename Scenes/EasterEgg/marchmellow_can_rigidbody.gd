extends RigidBody3D

var rng = RandomNumberGenerator.new()
var rgnPos: Vector3
func _ready():
	var my_random_x = rng.randf_range(-10.0, 10.0)
	var my_random_y = rng.randf_range(-10.0, 10.0)
	var my_random_z = rng.randf_range(-10.0, 10.0)
	rgnPos.x = my_random_x
	rgnPos.y = my_random_y
	rgnPos.z = my_random_z
	apply_force(rgnPos, global_position)
