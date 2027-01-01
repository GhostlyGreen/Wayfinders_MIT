extends AudioStreamPlayer3D

var start = preload("res://Assets/Audio/SFX/LanternStart.wav")
var extinguish = preload("res://Assets/Audio/SFX/fireout.wav")
var electric = preload("res://Assets/Audio/SFX/Machines/electric.wav")

var fail = preload("res://Assets/Audio/SFX/LanternFail.wav")

func play_sound(sound):
	var pitch = randf_range(0.95, 1.05)
	pitch_scale = pitch
	stream = sound
	play()

func play_sound_safe(sound):
	if stream == sound and playing == true:
		return
	else:
		var pitch = randf_range(0.95, 1.05)
		pitch_scale = pitch
		stream = sound
		play()

func stop_sound():
	playing = false
