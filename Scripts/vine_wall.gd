@tool
extends Node3D
#Detection
@onready var detector = $Detector
@onready var clogDetector = $ClogDetector/DetectorShape
@onready var collision = $Collision/Shape
@onready var detectionTimer = $DetectionTimer
#Asthetic
@onready var Box = $Vines
@onready var audio = $SFX
@onready var isPlayerClogging = false

#GHOSTLY
#HEYYYYYY
#IF YOU WANT TO ADJUST SIZE IN EDITOR THEN TOGGLE BOTH OF THESE TRUE ONLY FOR INSTANCE
#DONT EDIT SIZE IN ROOTNODE, make copy and place whereever, then toggle bools, then adjust
# sizex & sizey
#ALSO I DITCHED MODEL SO WE COULD USE THIS CUSTOM SIZE THING ITS COOL
@export var ADJUST_IN_EDITOR = false
@export var if_Custom_Size = false
@export var sizex : float = 1.0
@export var sizey : float = 1.0

#MISC
var Is_Grown = false
var is_in_sensitive_light_zone = false

func _ready() -> void:
	if if_Custom_Size:
		collision.shape.size.x = sizex
		collision.shape.size.y = sizey
		Box.size.x = sizex
		Box.size.y = sizey
		clogDetector.shape.size.x = sizex
		clogDetector.shape.size.y = sizey
	if not Engine.is_editor_hint():
		collision.disabled = false
		Box.visible = false

func _process(delta): #This is just to edit size in editor
	if Engine.is_editor_hint() and ADJUST_IN_EDITOR:
		if if_Custom_Size:
			collision.shape.size.x = sizex
			collision.shape.size.y = sizey
			Box.size.x = sizex
			Box.size.y = sizey
			clogDetector.shape.size.x = sizex
			clogDetector.shape.size.y = sizey
	else:
		pass

func Grow():
	Is_Grown = true
	
	#Animate vines growing here
	collision.disabled = false
	Box.visible = true
	audio.play_sound(audio.close)
	pass

func Shrink():
	Is_Grown = false
	
	#Animate vines shrinking here
	Box.visible = false
	collision.disabled = true
	audio.play_sound(audio.open)
	pass


func _on_detection_timer_timeout(): # WE NEED TO AVOID CALLING THIS SO OFTEN IF PLAYER ISNT EVEN CLOSE
	for body in detector.get_overlapping_areas():
		if body.is_in_group("light_sensitive"): #Entering light
			if (!is_in_sensitive_light_zone):
				is_in_sensitive_light_zone = true
				if !isPlayerClogging:
					Grow()
				print("grow")
			return
		
		
	if (is_in_sensitive_light_zone): # If code reaches here its because vines are not in light zone
		is_in_sensitive_light_zone = false
		Shrink()
		print("shrink")


func _on_clog_detector_body_entered(body): 
	if body.is_in_group("player"):
		isPlayerClogging = true
		print("Player inside, dont grow")


func _on_clog_detector_body_exited(body):
	if body.is_in_group("player"):
		isPlayerClogging = false
		print("Player gone, grow at will")
