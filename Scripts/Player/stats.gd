extends Node3D

# HOWDY THERE FROM WARREN
@export_category("Movement")
@export var run_speed = 4.0
@export var crouch_speed = run_speed / 2 
@export var jump_inital_velocity = 3

@export var ground_acceleration = 27
@export var air_acceleration = 9


@export var fall_acc = 20

@export var can_lunge = true 

var target_velocity
var direction = Vector3.ZERO # This will update per frame, store last direction held
