extends Area3D #Detect light zones around player to deterine if player is in light

@onready var player = get_parent()
@onready var stats = %Stats # For resetting lunge based on light


@onready var lunge_Reset = $Lunge_Reset_Timer
@onready var detection_timer = $ZoneDetectionTimer
@onready var audio = $"../Audio"

@onready var dark = %ColorRect
@onready var blur = %Blur

signal player_entered_light
signal player_entered_dark
signal player_died
signal save_campfire_checkpoint

var time: float = 1.1
var in_dark := false

var is_in_light_zone: bool = false
var is_lanturn_protected: bool = false #If lanturn is on then player is "in light"
var is_in_campfire : bool = false

var tween1 : Tween
var tween2: Tween
var tween3: Tween

const TIME_BEFORE_DEATH = 2.0
const TIMER_SCAN_TIME_LUNGE = 0.1
@export var TIMER_SCAN_TIME_ENERGY = 0.25

func _ready():
	player_entered_dark.connect(on_entered_dark)
	player_entered_light.connect(on_entered_light)
	player_died.connect(on_player_died)

func _physics_process(delta: float) -> void:
	if detection_timer.is_stopped():
		detection_timer.start(TIMER_SCAN_TIME_ENERGY)

	if (is_in_campfire == true) and (lunge_Reset.is_stopped() == true) and (stats.can_lunge == false):
		lunge_Reset.start(TIMER_SCAN_TIME_LUNGE)

	if in_dark:
		time -= delta
	elif not in_dark:
		time += delta
	
	
	if time > 2.0:
		time = 2.0

	if time < 0.0:
		time = 0.0
	
	if time == 0.0:
		player_died.emit()

func update_firefly_nodes():
	var targets = get_tree().get_nodes_in_group("firefly_node")
	for target in targets:
		target.update_state_on_checkpoint()

func _on_lantern_toggle_lanturn(state:bool): #signal from lanturn
	is_lanturn_protected = state #Set bool equal to lanturn state
	
	#This will take explaining, but there are 4 paths
	if(state):
		if(is_in_light_zone):
			#Do nothing, already in light
			pass
		else:
			#Player turned on light in the dark, so toggle light 
			player_entered_light.emit()
		pass
	else:
		if(is_in_light_zone):
			#Do nothing, already in light
			pass
		else:
			#Player turned off light in the dark, so toggle dark
			player_entered_dark.emit()


func _on_timer_timeout() -> void:
	stats.can_lunge = true
	player.lanternUI.not_ready_lunge()

func _on_zone_detection_timer_timeout(): #Check what zone or not the player is in
	for body in get_overlapping_areas():
		if body.is_in_group("light_zone"): #Entering light
			if (!is_in_light_zone):
				is_in_light_zone = true
				
				if body.is_in_group("campfire"): #Entering campfire
					if (!is_in_campfire):
						is_in_campfire = true
						update_firefly_nodes()
				
				if (!is_lanturn_protected):
					player_entered_light.emit()
			return 
			#As long as we dont have alot of zones this will work
			# Another option is a temp bool that checks off each zone that HASNT been entered, and resets after this return


	if (is_in_light_zone):
		is_in_light_zone = false
		if (!is_lanturn_protected):
			player_entered_dark.emit()

	if (is_in_campfire):
		is_in_campfire = false


func Checkpoint():
	is_in_campfire = true
	save_campfire_checkpoint.emit()
	update_firefly_nodes()
	player.last_campfire_position = global_position

func on_entered_dark():
	in_dark = true
	
	var time_left = time
	
	if tween1 and tween1.is_valid():
		tween1.kill()
	tween1 = create_tween()
	tween1.set_trans(Tween.TRANS_SINE)
	tween1.set_ease(Tween.EASE_IN_OUT)
	
	
	
	audio.play_darkness_swelling(2-time_left)
	tween1.tween_property(dark,"material:shader_parameter/multiplier", -15.0, time_left)

func on_entered_light():
	audio.stop_darkness_swelling()
	var time_left = 2 - time
	in_dark = false
	if tween1 and tween1.is_valid():
		tween1.kill()
	tween1 = create_tween()
	tween1.set_trans(Tween.TRANS_LINEAR)
	tween1.set_ease(Tween.EASE_IN)
	tween1.tween_property(dark,"material:shader_parameter/multiplier", 1, time_left)

func on_player_died():
	in_dark = false
	time = 2.0
	blur.material.set_shader_parameter("blur_amount", 5.0)
	
	
	if tween3 and tween3.is_valid():
		tween3.kill()
	tween3 = create_tween()
	tween3.set_trans(Tween.TRANS_SINE)
	tween3.set_ease(Tween.EASE_IN_OUT)
	
	if tween2 and tween2.is_valid():
		tween2.kill()
	tween2 = create_tween()
	tween2.set_trans(Tween.TRANS_SINE)
	tween2.set_ease(Tween.EASE_OUT)
	
	tween3.tween_property(dark,"material:shader_parameter/multiplier", 1.0, 1.0)
	tween2.tween_property(blur, "material:shader_parameter/blur_amount", 0, 1.5)
