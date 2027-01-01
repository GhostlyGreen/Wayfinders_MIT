extends Node3D
@onready var world = %WorldEnvironment
@onready var env: Environment = world.environment
@onready var music = %Music
var tween : Tween
var tween2 : Tween

var song = preload("res://Assets/Audio/Music/Travlerers.mp3")

func _on_detector_area_entered(area: Area3D) -> void:
	#env.ambient_light_energy = 0
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN)
	tween.set_parallel(true)
	
	music.volume_db = -5
	music.stream = song
	music.play()

	env.adjustment_enabled = true

	tween.tween_property(env, "adjustment_brightness", 0.9, 1.5)
	tween.tween_property(env, "adjustment_contrast", 1.1, 1.5)
	tween.tween_property(env, "adjustment_saturation", 0.85, 1.5)
	tween.tween_property(env, "glow_bloom", 0.1, 0.75)
	tween.tween_property(env, "glow_hdr_threshold", 1.0, 1.5)
	tween.tween_property(env, "volumetric_fog_density", world.VOL_FOG_CAVE, 1.5)


func _on_detector_area_exited(area: Area3D) -> void:
	if tween and tween.is_valid():
		tween.kill()

	env.ambient_light_color = Color.html("000000")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_BG
	env.ambient_light_energy = 1.0
	env.adjustment_enabled = false

	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)

	tween.set_parallel(true)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(env, "glow_intensity", 0.5, 0.25)
	tween.tween_property(env, "glow_bloom", 0.75, 0.25)
	tween.tween_property(env, "glow_hdr_threshold", 0.75, 0.25)
	tween.tween_property(env, "volumetric_fog_density", 0.15, 0.25)
	
	tween.set_parallel(false)
	tween.set_trans(Tween.TRANS_EXPO)
	tween.set_ease(Tween.EASE_IN)
	tween.set_parallel(true)
	tween.tween_property(env, "glow_intensity", 0.2, 7)
	tween.tween_property(music, "volume_db", -80, 0.25)
	
	tween.tween_property(env, "glow_bloom", 0.25, 7)
	tween.tween_property(env, "glow_hdr_threshold", 1.0, 7)
	tween.tween_property(env, "volumetric_fog_density", world.VOL_FOG_DEFAULT, 7)
	
