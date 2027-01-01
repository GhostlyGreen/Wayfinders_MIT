extends Node3D

@onready var player = $Footsteps
@onready var timer = $FootstepCooldown
@onready var cryptid = $Cryptid
@onready var swell = $Swelling
@onready var map = $Map

@onready var lens = $"../Node3D/Camera3D"

# NOTE GAMEPLAY
var dirt_footsteps = [
preload("res://Assets/Audio/SFX/DirtStep1-1.wav"),
preload("res://Assets/Audio/SFX/DirtStep1-2.wav"),
preload("res://Assets/Audio/SFX/DirtStep1-3.wav"),
preload("res://Assets/Audio/SFX/DirtStep2-1.wav"),
preload("res://Assets/Audio/SFX/DirtStep2-2.wav"),
preload("res://Assets/Audio/SFX/DirtStep2-3.wav"),
preload("res://Assets/Audio/SFX/DirtStep3-1.wav"),
]

var cryptid_alerted = [
preload("res://Assets/Audio/SFX/Cryptid/Alerted.wav"),
]
var darkness_swelling = [
preload("res://Assets/Audio/SFX/ImpendingDoomApproaches.wav"),
]
var map_crumple = [
preload("res://Assets/Audio/SFX/Book/OpenBook.mp3"),
]

var lunge = preload("res://Assets/Audio/SFX/Lunge.wav")
var jump = preload("res://Assets/Audio/SFX/Jump.wav")

var sound_ready = true

func get_pitch_mod():
	var pitch = randf_range(0.95, 1.05)
	return pitch

func get_footstep():
	var sound = dirt_footsteps.pick_random()
	return sound

func get_alert():
	var sound = cryptid_alerted.pick_random()
	return sound
	
func get_swell():
	var sound = darkness_swelling.pick_random()
	return sound
	
func get_map_crumple():
	var sound = map_crumple.pick_random()
	return sound

func get_cooldown():
	var time = randf_range(.45, .55)
	return time



# NOTE FUNCTIONS
func play(sound):
	player.stream = sound
	player.pitch_scale = get_pitch_mod()
	player.play()

func play_dirt_footstep():
	if sound_ready == true:
		sound_ready = false
		timer.start(get_cooldown())
		var sound = get_footstep()
		player.stream = sound
		player.volume_db = randf_range(-20, -28)
		player.pitch_scale = get_pitch_mod()
		lens.add_trauma(0.5)
		player.play()

func play_alerted(): #When monster gets you
	var sound = get_alert()
	cryptid.stream = sound
	cryptid.volume_db = randf_range(-20, -28)
	cryptid.pitch_scale = get_pitch_mod()
	cryptid.play()
func play_darkness_swelling(time): # When entering darkness
	var sound = get_swell()
	swell.stream = sound
	swell.volume_db = randf_range(-20, -28)
	swell.pitch_scale = get_pitch_mod()
	swell.play(time)
func stop_darkness_swelling():
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_EXPO)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property($Swelling, "volume_db", -50, 0.5)

func open_Map_SFX():
	var sound = get_map_crumple()
	map.stream = sound
	map.pitch_scale = get_pitch_mod()
	map.play()
	


func _on_footstep_cooldown_timeout() -> void:
	sound_ready = true
