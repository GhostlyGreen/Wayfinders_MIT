extends Node3D

enum LightState {
	Off,
	On,
	Flickering
}
@export var light_State: LightState = LightState.Off

enum EngineState {
	Off,
	On
}
@export var engine_State: EngineState = EngineState.Off

#Exports
@export var delay_Until_On = 1.0
@export var On_For_Time = 0
@export var Off_For_Time = 0
#Lights
@onready var Headlights = $MainLight
@onready var Sublights = $SubLight
@onready var LightZone = $LightZone
#Model
@onready var model = $Model
@onready var modelAni = $Model/AnimationPlayer
#Sounds
@onready var audio = $Engine

func _ready():
	SetUp()
	pass
	
func SetUp():
	if light_State == LightState.Off:
		Turn_Off_Light()
	elif light_State == LightState.On:
		Turn_On_Light()
	elif light_State == LightState.Flickering:
		Turn_Off_Light()
		#DelayTimer.start(delay_Until_On)
		pass
		
	if engine_State == EngineState.Off:
		Turn_Off_Engine()
	elif engine_State == EngineState.On:
		Turn_On_Engine()

func Turn_Off_Light():
	Headlights.visible = false
	LightZone.monitorable = false
	Sublights.visible = false
	if engine_State == EngineState.Off:
		Sublights.visible = false
	pass

func Turn_On_Light():
	Headlights.visible = true
	LightZone.monitorable = true
	Sublights.visible = true
	pass


func Turn_On_Engine():
	Sublights.visible = true
	modelAni.play("Engine_Running")
	audio.play()

func Turn_Off_Engine():
	Sublights.visible = false
	modelAni.stop()
	audio.stop()

	
