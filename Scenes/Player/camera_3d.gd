extends Camera3D

var trauma_reduction_rate := 1.25
var trauma := 0.0
var time := 0.0

@onready var initial_rotation := rotation_degrees 

@export var max_x := 10.0
@export var max_y := 10.0
@export var max_z := 5.0

@export var noise : FastNoiseLite
@export var noise_speed := 50.0

var tween : Tween

func _process(delta: float) -> void:
	time += delta
	trauma = max(trauma - delta * trauma_reduction_rate, 0.0)
	
	var rotatation_target_x = initial_rotation.x + max_x * get_shake_intensity() * get_noise_from_seed(0)
	var rotatation_target_y = initial_rotation.y + max_y * get_shake_intensity() * get_noise_from_seed(1)
	var rotatation_target_z = initial_rotation.z + max_z * get_shake_intensity() * get_noise_from_seed(2)
	
	rotation_degrees.x = lerp(rotation_degrees.x, rotatation_target_x, delta / 0.1)
	rotation_degrees.y = lerp(rotation_degrees.y, rotatation_target_y, delta / 0.1)
	rotation_degrees.z = lerp(rotation_degrees.z, rotatation_target_z, delta / 0.1)

func add_trauma(trauma_amount: float):
	trauma = clamp(trauma + trauma_amount, 0.0, 1.0)

func get_shake_intensity() -> float:
	return trauma

func get_noise_from_seed(_seed: int) -> float:
	noise.seed = _seed
	return noise.get_noise_1d(time * noise_speed)
