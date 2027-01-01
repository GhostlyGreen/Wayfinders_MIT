extends Node3D

var Is_On = false

@onready var model = $Model
@onready var modelAni = $Model/AnimationPlayer

@export var connected_Nodes: Array[NodePath] = [] #Set nodepaths in inspector
@onready var resolved_Nodes: Array[Node] = [] #Convert to nodes

#Visual stuff
@onready var emergency = $EmergencyLight
@onready var ActiveLight = $ActiveLight
@onready var ActiveParticles = $ActiveParticles
@onready var ActiveSmoke = $SnorkleSmoke
@onready var audio = $AudioStreamPlayer3D
@onready var audio2 = $AudioStreamPlayer3D2

#Charging stuff from Floodlight
var lantern
@export var active := false
@export var cost_for_01_charge = 0.025/2
var is_charging := false # actually, only checks if is in radius
var charge_level := 0.0 # float from 0 to 1, turn on at 1
var is_player_near = false

func isOff(): #Used for prompt
	if Is_On:
		return false
	else:
		return true

func _ready():
	Setup()
	for path in connected_Nodes:
		if has_node(path):
			resolved_Nodes.append(get_node(path))
	pass

func Setup():
	emergency.visible = true
	ActiveLight.visible = false
	ActiveParticles.visible = false
	ActiveSmoke.visible = false

func Activate(): # Turn on generator and all objects its powering
	Is_On = true
	ActiveLight.visible = true
	ActiveParticles.visible = true
	ActiveSmoke.visible = true
	modelAni.play("Engine_Running")
	audio2.play()
	audio.play()
	#Play sound that loops
	#Activate all objects in the array 
	if resolved_Nodes.size() > 0:
		for object in resolved_Nodes:
			object.Activate_From_Generator()



func  _process(_delta: float) -> void:
	if is_charging == true and lantern.is_lanturn_on == true and is_player_near:
		lantern.drain_lantern(cost_for_01_charge)
		lantern.sfx.play_sound_safe(lantern.sfx.electric)
		charge_level += 0.025
		if charge_level >= 1: #Done charging
			is_charging = false
			active = true
			emergency.visible = false
			lantern.sfx.stop_sound()
			Activate()
	else:
		pass


func _on_player_detector_area_entered(area):
	is_player_near = true
	if active == false:
		lantern = area.get_parent()
		if lantern.has_method("drain_lantern"):
			is_charging = true


func _on_player_detector_area_exited(area):
	is_player_near = false
	if active == false:
		lantern = area.get_parent()
		if lantern.has_method("drain_lantern"):
			is_charging = false
