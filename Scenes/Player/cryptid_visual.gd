extends Node3D

@onready var timer = $Timer
@onready var player = get_parent()

const mRADIUS = 15
const MRADIUS = 35

func random_point(min_radius: float, max_radius: float) -> Vector3:
	var angle = randf_range(0.0, TAU)
	var distance = sqrt(randf_range(pow(min_radius, 2) / pow(max_radius, 2), 1.0)) * max_radius
	return Vector3(cos(angle) * distance, randf_range(1.0,3.0), sin(angle) * distance)

func appear():
	global_position = player.global_position + random_point(mRADIUS, MRADIUS)
	visible = true
	await get_tree().create_timer(randf_range(0.5,4.0)).timeout
	visible = false
	timer.wait_time = get_time()
	timer.start()

func get_time():
	var time = randf_range(60,240)
	return time

func _ready() -> void:
	visible = false
	global_position = player.global_position + random_point(mRADIUS, MRADIUS)
	timer.wait_time = get_time()
	timer.start()


func _on_timer_timeout() -> void:
	appear()
