extends Node3D
class_name chargeable_light


@export var active := false
@export var cost_for_01_charge = 0.025/2

@export var fake_light_zone_for_Ostro = false #Used for ostro's death scene in cave.
#Light zone is wayyy too large to fit into cave without overlapping other sections so i just disabled it entirely
var charging := false # actually, only checks if is in radius
var charge := 0.0 # float from 0 to 1, turn on at 1

var current_tween: Tween

var on = false

const STRENGTH = 6.0

var lantern

@onready var audio = $AudioStreamPlayer3D
@onready var emergency = $EmergencyLight
@onready var spot = $LIGHT
@onready var screen = $ScreenLight

@onready var lightzone = $LightZone

func _ready() -> void:
	if active == true:
		emergency.visible = false
		spot.visible = true
		screen.visible = true
	else:
		emergency.visible = true
		spot.visible = false
		screen.visible = false
		lightzone.monitorable = false
		lightzone.monitoring = false

	if fake_light_zone_for_Ostro:
		lightzone.monitorable = false
		lightzone.monitoring = false

func play_sound():
	audio.pitch_scale = randf_range(0.95,1.05)
	audio.play()

func Complete_Charge():
	on = true
	if current_tween and current_tween.is_valid():
		current_tween.kill()
	current_tween = create_tween()
	current_tween.set_trans(Tween.TRANS_BOUNCE)
	current_tween.set_ease(Tween.EASE_IN)
	
	emergency.visible = false
	play_sound()
	spot.visible = true
	screen.visible = true
	screen.light_energy = 0
	spot.light_energy = 0
	
	
	current_tween.tween_property(spot, "light_energy",7.0, 0.5)
	current_tween.tween_property(screen, "light_energy",2.0, 0.5)
	if fake_light_zone_for_Ostro:
		lightzone.monitorable = false
		lightzone.monitoring = false
	else:
		lightzone.monitorable = true
		lightzone.monitoring = true

func  _physics_process(delta: float) -> void:

	if charging == true and lantern.is_lanturn_on == true:
		lantern.drain_lantern(cost_for_01_charge)
		lantern.sfx.play_sound_safe(lantern.sfx.electric)
		charge += 0.025
		if charge >= 1:
			charging = false
			active = true
			lantern.sfx.stop_sound()
	else:
		pass


	if active == true:
		if on == false:
			Complete_Charge()
		
	else:
		emergency.visible = true
		spot.visible = false
		screen.visible = false
		lightzone.monitorable = false
		lightzone.monitoring = false
		if active == false and charge > 0.0:
			charge -= 0.5 * delta

func Activate_From_Generator():
	print("Turn on from generator")
	# I cant turn on this floodlight from here for some reason?

func _on_area_detector_area_entered(area: Area3D) -> void:
	lantern = area.get_parent()
	if (lantern.has_method("drain_lantern")) and (active == false):
		charging = true
		

func _on_area_detector_area_exited(area: Area3D) -> void:
	lantern = area.get_parent()
	if (lantern.has_method("drain_lantern")) and (active == false):
		charging = false
