extends Node3D

@onready var light = $OmniLight3D
@onready var lightZone = $FireflyLightZone
@onready var interact_box = $InteractableBox
@onready var firefly_Model = $FireflyModel

@onready var timer = $Ambient/Timer
@onready var ambient = $Ambient
@onready var collect = $Collect

var tween: Tween


var is_temp_collected = false
var is_collected = false

@export var saveLight = 8

func _ready() -> void:
	timer.wait_time = randf_range(5.0, 20.0)
	timer.start()

func update_state_on_checkpoint():
	if(is_temp_collected):
		PersistFireFlyState()
		

func update_state_on_death():
	if(is_temp_collected):
		ResetState()


func ResetState(): #Reset when player dies before reaching checkpoint
	interact_box.monitorable = true
	lightZone.monitorable = true
	interact_box.set_collision_layer_value(7,true) #Weird fix ik
	is_temp_collected = false
	light.light_energy = saveLight
	firefly_Model.visible = true

#When player picks up firefly via prompt
func CollectFireFly():
	if(!is_collected):
		if(!is_temp_collected):
			
			if tween and tween.is_valid():
				tween.kill()
			tween = create_tween()
			tween.set_trans(Tween.TRANS_SINE)
			tween.set_ease(Tween.EASE_OUT)
			
			interact_box.monitorable = false
			interact_box.set_collision_layer_value(7,false) #Weird fix ik
			lightZone.monitorable = false

			is_temp_collected = true
			firefly_Model.visible = false
			collect.pitch_scale = randf_range(0.95, 1.05)
			collect.play()
			tween.tween_property(light, "light_energy", 0, 0.5)
	
	

func PersistFireFlyState(): #Save state on checkpoint
	is_temp_collected = false
	is_collected = true
	firefly_Model.visible = false
	light.light_energy = 0



func _on_timer_timeout() -> void:
	if is_collected == true or is_temp_collected == true:
		ambient.pitch_scale = randf_range(0.95, 1.05)
		ambient.play()
		timer.wait_time = randf_range(5.0, 20.0)
		timer.start()
	
