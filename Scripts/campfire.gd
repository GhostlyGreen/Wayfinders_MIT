extends Node3D
@onready var Player =  get_node("/root/Forest/Player")

@onready var fire = $FireStuff
@onready var sound = $CampfireSFX
@onready var sound2 = $CampfireSFX2
@onready var music = $CampfireMUSIC

@onready var fire_particles = $FireStuff/fire
@onready var particles1 = $FireStuff/Smoke
@onready var particles3 = $FireStuff/Sparks

@onready var campfire_detection = $CampfireArea3D

@onready var Pre_Lit_Light_Zone = $LightZone
@onready var light = $FireStuff/CampfireLight
@onready var upwardslight = $FireStuff/UpwardsLight

@onready var RespawnPoint = $RespawnPoint


@export var lit := true
@export var plays_Music = true
@export var plays_Music_On_Death = true

func isLit():
	return lit

func _ready() -> void:
	light.light_energy = 0
	upwardslight.light_energy = 0
	if lit == true:
		Activate_Campfire()
	else:
		Deactivate_Campfire()
	if !plays_Music:
		music.volume_db = -120

func interact():
	Player.zoneDetector.Checkpoint()
	if !lit:
		Activate_Campfire()
		
		sound2.pitch_scale = randf_range(.95,1.05)
		sound2.play()
	else:
		pass

func Activate_Campfire():
	if(!lit):
		lit = true
		
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_EXPO)
	tween.set_ease(Tween.EASE_OUT)
	
	light.visible = true
	upwardslight.visible = true
	Pre_Lit_Light_Zone.visible = false
	
	tween.tween_property(light, "light_energy",3.0, 2.0) # originally 9 with 0.5 VF
	tween.tween_property(upwardslight, "light_energy",1.5, 2.0)
	
	fire_particles.visible = true
	particles1.visible = true
	particles3.visible = true
	
	campfire_detection.monitorable = true
	Pre_Lit_Light_Zone.visible = false
	
	if sound.playing != true:
		sound.playing = true
		music.playing = true

func Deactivate_Campfire():
	if lit:
		lit = false
	light.visible = false
	upwardslight.visible = false
	Pre_Lit_Light_Zone.visible = true
	
	fire_particles.visible = false
	particles1.visible = false
	particles3.visible = false
	
	sound.playing = false
	music.playing = false
	campfire_detection.monitorable = false
	Pre_Lit_Light_Zone.visible = true

func reset_music_on_death(): #resets music, called when player dies, lines up with "swell" track
	if plays_Music_On_Death:
		if sound.playing:
			music.volume_db = -20
			music.play()
