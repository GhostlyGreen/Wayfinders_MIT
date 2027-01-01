extends Node3D

enum StreetLightState {
	Off,
	On,
	Flickering
}
@export var state: StreetLightState = StreetLightState.Off

@export var FlickerWhenPowered = false
@export var randomDelay = false
@export var delay_Until_On = 1.0
@export var On_For_Time = 0
@export var Off_For_Time = 0


var current_tween : Tween

var Light_Is_On = false
@onready var lights = $Lights
@onready var lightzone = $LightZoneArea3D

@onready var spot = $Lights/AreaLight3D
@onready var omni = $Lights/OmniLight3D

@onready var DelayTimer = $DelayTimer
@onready var OnTimer = $TimerUntilLightOn
@onready var OffTimer = $TimerUntilLightOff

@onready var audio = $AudioStreamPlayer3D

const SPOT_STRENGTH = 2.0 #14
const OMNI_STRENGTH = 0.75

var on = preload("res://Assets/Audio/SFX/Machines/PowerOn.mp3")
var off = preload("res://Assets/Audio/SFX/Machines/PowerOff.wav")

func _ready():
	$GPUParticles3D.emitting = false
	if (Off_For_Time > 0): OnTimer.wait_time = Off_For_Time
	if (On_For_Time > 0): OffTimer.wait_time = On_For_Time
	
	spot.light_energy = 0
	omni.light_energy = 0
	
	if state == StreetLightState.Off:
		Turn_Off_Light()
	if state == StreetLightState.On:
		Turn_On_Light()
	if state == StreetLightState.Flickering:
		if(randomDelay):
			DelayTimer.start(randf_range(0,5))
		else:
			DelayTimer.start(delay_Until_On)
	

func ToggleLight():
	if(Light_Is_On):
		Turn_Off_Light()
	else:
		Turn_On_Light()

func Turn_On_Light():
	if current_tween and current_tween.is_valid():
		current_tween.kill()
	current_tween = create_tween()
	current_tween.set_parallel(true)
	current_tween.set_trans(Tween.TRANS_BOUNCE)
	current_tween.set_ease(Tween.EASE_IN)
	
	current_tween.tween_property(omni, "light_energy",OMNI_STRENGTH, 0.5)
	current_tween.tween_property(spot, "light_energy",SPOT_STRENGTH, 0.5)
	
	
	audio.stream = on
	audio.pitch_scale = randf_range(0.95, 1.05)
	audio.play()
	$GPUParticles3D.emitting = true
	Light_Is_On = true
	lights.visible = true
	lightzone.monitorable = true
	if state == StreetLightState.Flickering:
		OffTimer.start()

func Turn_Off_Light():
	if current_tween and current_tween.is_valid():
		current_tween.kill()
	current_tween = create_tween()
	current_tween.set_parallel(true)
	current_tween.set_trans(Tween.TRANS_EXPO)
	current_tween.set_ease(Tween.EASE_OUT)
	
	audio.stream = off
	audio.pitch_scale = randf_range(0.95, 1.05)
	audio.play()
	
	current_tween.tween_property(omni, "light_energy",0, 0.25)
	current_tween.tween_property(spot, "light_energy",0, 0.25)
	
	$GPUParticles3D.emitting = true
	Light_Is_On = false
	#lights.visible = false
	lightzone.monitorable = false
	if state == StreetLightState.Flickering:
		OnTimer.start()


func _on_timer_to_light_on_timeout():
	Turn_On_Light()
func _on_timer_to_light_off_timeout(): 
	Turn_Off_Light()


func _on_delay_timer_timeout():
	Turn_On_Light()


func Activate_From_Generator():
	print("Turn on from generator")
	if FlickerWhenPowered:
		state = StreetLightState.Flickering
		if(randomDelay):
			DelayTimer.start(randf_range(0,5))
		else:
			DelayTimer.start(delay_Until_On)
	else:
		state = StreetLightState.On
		if(randomDelay):
			DelayTimer.start(randf_range(0,5))
		else:
			DelayTimer.start(delay_Until_On)
