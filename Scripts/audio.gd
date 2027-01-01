extends Node3D

@onready var timer = $Timer
@onready var C = $AudioStreamPlayer3D
@onready var E = $AudioStreamPlayer3D2
@onready var G = $AudioStreamPlayer3D3
@onready var B = $AudioStreamPlayer3D4

@onready var sound = [
	C,
	E,
	G,
	B,
]

func _ready() -> void:
	timer.start()

func play_sound():
	var player = sound.pick_random()
	player.play()
	timer.start()


func _on_timer_timeout() -> void:
	play_sound()
