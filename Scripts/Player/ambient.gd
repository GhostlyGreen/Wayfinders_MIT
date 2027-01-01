extends AudioStreamPlayer3D

@onready var cooldown = $Cooldown

var duration: float
var sounds = [
	preload("res://Assets/Audio/SFX/Ambient/Crickets.wav"),
	preload("res://Assets/Audio/SFX/Ambient/Owl.wav"),
	preload("res://Assets/Audio/SFX/Ambient/Wolf.wav"),
	preload("res://Assets/Audio/SFX/Ambient/Cicada.wav"),
	preload("res://Assets/Audio/SFX/Ambient/Wind.wav"),
	preload("res://Assets/Audio/SFX/Ambient/frog.wav"),
	preload("res://Assets/Audio/SFX/Ambient/twig.wav"),
	preload("res://Assets/Audio/SFX/Ambient/leaves.wav"),
]



const RADIUS = 15
const RADIUS2 = 50

func random_point(min_radius: float, max_radius: float) -> Vector3:
	var angle = randf_range(0.0, TAU)
	var distance = sqrt(randf_range(pow(min_radius, 2) / pow(max_radius, 2), 1.0)) * max_radius
	return Vector3(cos(angle) * distance, randf_range(1.0,3.0), sin(angle) * distance)

func _ready() -> void:
	await get_tree().create_timer(randf_range(5,15)).timeout
	play_sound()

func play_sound():
	volume_db = -12
	duration = randf_range(10.0, 25.0)
	var sfx = sounds.pick_random()
	stream = sfx
	position = random_point(RADIUS, RADIUS2)
	pitch_scale = randf_range(0.95, 1.05)
	play()
	cooldown.start(duration)

func _on_cooldown_timeout() -> void:
	play_sound()
