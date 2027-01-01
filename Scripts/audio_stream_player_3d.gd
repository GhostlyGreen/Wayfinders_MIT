extends AudioStreamPlayer3D

var open = preload("res://Assets/Audio/SFX/Vine/VineOpen.wav")
var close = preload("res://Assets/Audio/SFX/Vine/VineClose.wav")

func play_sound(sound):
	stream = sound
	pitch_scale = randf_range(0.95, 1.05)
	play()
