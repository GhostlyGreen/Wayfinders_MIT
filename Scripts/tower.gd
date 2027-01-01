extends Node3D

@onready var player = $"../../../Player"
@onready var FX = $"../../../Player/RED"
@onready var music = %Music
var search = preload("res://Assets/Audio/Music/TheSearch.mp3")
var is_powered = false

var current_power = 0
const power_needed = 5

#What to trigger when activated
@export var connected_Nodes: Array[NodePath] = [] #Set nodepaths in inspector
@onready var resolved_Nodes: Array[Node] = [] #Convert to nodes
#Audio
@onready var audio = $AudioStreamPlayer3D

var tween : Tween

#Lights
@onready var light1 = $Light1
@onready var light2 = $Light2
@onready var light3 = $Light3
@onready var light4 = $Light4

@onready var level1 = $"StatusLights/1"
@onready var level2 = $"StatusLights/2"
@onready var level3 = $"StatusLights/3"
@onready var level4 = $"StatusLights/4"
@onready var level5 = $"StatusLights/5"
@onready var level6 = $"StatusLights/6"


var play_number = 1

func _ready():
	light3.visible = false
	light4.visible = false
	for path in connected_Nodes:
		if has_node(path):
			resolved_Nodes.append(get_node(path))

func Activate_From_Generator():
	print("Turn on from generator")
	current_power += 1
	
	if current_power == 1: level1.visible = true
	elif current_power == 2: level2.visible = true
	elif current_power == 3: level3.visible = true
	elif current_power == 4: level4.visible = true
	elif current_power == 5: level5.visible = true
	elif current_power == 6: level6.visible = true
	
	if current_power >= power_needed and !is_powered:
		ACTIVATE_TRANSFORMER()
		
		pass


func ACTIVATE_TRANSFORMER():
	print("TRANSFORMER ON")
	is_powered = true
	
	light1.visible = false
	light2.visible = false
	
	light3.visible = true
	light4.visible = true
	
	level1.visible = false
	level2.visible = false
	level3.visible = false
	level4.visible = false
	level5.visible = false
	level6.visible = false
	
	if resolved_Nodes.size() > 0:
		for object in resolved_Nodes:
			object.Activate_From_Generator()
	audio.stop()
	FX.emitting = false
	pass

func _on_area_3d_area_entered(area: Area3D) -> void:
	if !is_powered:
		FX.emitting = true
		audio.play()
		await get_tree().create_timer(10.0).timeout
		audio.volume_db = 5
		music.stream = search
		music.play()
		music.volume_db = -5


func _on_area_3d_area_exited(area: Area3D) -> void:
	FX.emitting = false
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN)
	
	tween.tween_property(music, "volume_db", -80, 5.0)
	await tween.finished
	music.stop()
	
