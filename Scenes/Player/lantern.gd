extends Node3D # Script that handles toggling lanturn and providing player protection from dark

signal toggle_lanturn(bool)
signal next_sound

@onready var Player =  get_node("/root/Forest/Player")
@onready var physics: RigidBody3D = get_node("/root/Forest/PhysicsLanternLamp")

@onready var lanternUI = get_node("/root/Forest/Player/UI/lanturn_settings_GUI")
@onready var audio = $Clicks
@onready var sfx = $AltSounds

@onready var lightDetect = $Light/Colision

@onready var particles1 = $Sparks
@onready var particles2 = $GPUParticles3D2
@onready var fire = $fire


@onready var fuel_timer: Timer = $LanturnTimer
@onready var the_light: OmniLight3D = $Lantern/OmniLight3D
@export var light_Energy = 3.5

var CAN_LANTERN_BE_USED = false #Used when lantern is not equipped
var MENU_IS_NOT_OPEN = true #Used when mouse is locked

var is_lanturn_on: bool = false

@export var Show_Unlocked_Fuel = false
var fuel_value_in_seconds = 1.5 #how long does 1 fuel last? IN MULTIPLE OF ! (1x, 2x, ect)
const max_fuel_amount = 12.0 #Max fuel, locked at 12
@export var unlocked_fuel_amount = 1.0 #unlocked fuel via fireflies
@export var current_fuel_amount = 1.0 #current fuel used

var UI_Percent : float
var current_tween: Tween

@export var DEBUG_AutoPickUp = false
@export var LanternHook: RigidBody3D
@export var LanternHandle: RigidBody3D
@export var LanternLamp: RigidBody3D


func _ready() -> void:
	fuel_value_in_seconds = fuel_timer.wait_time  #Set timer to set fuel value (::
	lanternUI.set_tex_unlocked_fuel(unlocked_fuel_amount,Show_Unlocked_Fuel)
	lightDetect.disabled = true
	
	if DEBUG_AutoPickUp:
		LanternWasPickedUp()

func LanternWasPickedUp():
	CAN_LANTERN_BE_USED = true
	lanternUI.visible = true
	
	LanternHook.visible = true
	LanternHandle.visible = true
	LanternLamp.visible = true

func Menu_Opened_Set_Lock(val: bool):
	MENU_IS_NOT_OPEN = val

func _process(_delta): #input for turning on lanturn
	if !MENU_IS_NOT_OPEN:
		if(is_lanturn_on):deactivate_lanturn()
	
	if(CAN_LANTERN_BE_USED) and MENU_IS_NOT_OPEN:
			if Input.is_action_just_pressed("Test_Activate_Lanturn"):
				if(!is_lanturn_on):
					if get_fuel_amount() > 0:
						activate_lanturn()
					else:
						sfx.play_sound(sfx.fail)
						Flick_Lantern(25)
				else:
					deactivate_lanturn()
				
				

func _physics_process(_delta: float) -> void:
	if(Show_Unlocked_Fuel): #Current method
		UI_Percent = (get_fuel_amount_forUI() / (unlocked_fuel_amount * fuel_value_in_seconds)) * 100
	else: #Always show 12 fuel meter
		UI_Percent = (get_fuel_amount_forUI() / (max_fuel_amount * fuel_value_in_seconds)) * 100

	lanternUI.lantern.value = UI_Percent

func get_fuel_amount_forUI() -> float: #ONLY USE FOR METER
	var result = (current_fuel_amount * fuel_value_in_seconds) + fuel_timer.time_left
	return result
	
func get_fuel_amount() -> float: #USE FOR RETURNING FUEL LEVEL
	var result = current_fuel_amount + fuel_timer.time_left #Works for 1 second fuel
	return result
	

func activate_lanturn(): #Turn on
	if current_tween and current_tween.is_valid():
		current_tween.kill()
	current_tween = create_tween()
	current_tween.set_trans(Tween.TRANS_EXPO)
	current_tween.set_ease(Tween.EASE_OUT)
	
	if fuel_timer.is_stopped(): 
		current_fuel_amount -= 1
		fuel_timer.wait_time = fuel_value_in_seconds
		fuel_timer.start()
		
	lanternUI.lantern_tex_on()
	toggle_lanturn.emit(true)
	sfx.play_sound(sfx.start)
	lightDetect.disabled = false
	is_lanturn_on = true
	current_tween.tween_property(the_light, "light_energy",light_Energy, 0.5)
	Flick_Lantern(50)
	
	particles1.restart()
	particles1.emitting = true
	particles2.emitting = true
	fire.emitting = true
	fuel_timer.paused = false
	
	#play sound for lanturn turning on
	
func deactivate_lanturn(): #Turn off lanturn
	if current_tween and current_tween.is_valid():
		current_tween.kill()
	current_tween = create_tween()
	current_tween.set_trans(Tween.TRANS_EXPO)
	current_tween.set_ease(Tween.EASE_OUT)

	lanternUI.lantern_tex_off()
	toggle_lanturn.emit(false)
	lightDetect.disabled = true
	particles2.emitting = false
	particles1.emitting = false
	fire.emitting = false
	is_lanturn_on = false
	current_tween.tween_property(the_light, "light_energy",0, 0.3)
	fuel_timer.paused = true
	sfx.play_sound(sfx.extinguish)
	#play sound for lanturn turning off


func _on_lanturn_timer_timeout(): #Fuel ticks down every second then restarts timer if there is more fuel
	if (current_fuel_amount >= 1):
		audio.play_for_fuel(current_fuel_amount +1) #Play dial noise when starting the next fuel
		current_fuel_amount -= 1
		fuel_timer.wait_time = fuel_value_in_seconds
		fuel_timer.start()
	else:
		deactivate_lanturn() #If no fuel left then turn off lantern

func is_needing_refill():
	if current_fuel_amount < unlocked_fuel_amount:
		return true
	else:
		return false

func Refill_Lantern(): #call from campfire
	if is_lanturn_on:
		deactivate_lanturn()

	if is_needing_refill(): #You need to refill
		#QueryAmounts()
		
		if !current_fuel_amount + 1 > unlocked_fuel_amount:
			Flick_Lantern(100)
			audio.play_for_fuel(current_fuel_amount) #Play first dial noise
			current_fuel_amount += 1
			fuel_timer.stop()

		if current_fuel_amount + 1 > unlocked_fuel_amount:
			print("Fuel is full")
			current_fuel_amount = unlocked_fuel_amount
		#QueryAmounts()

func Add_Firefly():
	if unlocked_fuel_amount + 1 <= 12:
		Flick_Lantern(500)
		unlocked_fuel_amount += 1
		current_fuel_amount += 1
		lanternUI.set_tex_unlocked_fuel(unlocked_fuel_amount,Show_Unlocked_Fuel)

func drain_lantern(amount):
	var new_amount = fuel_timer.time_left - amount
	if new_amount > 0.0:
		fuel_timer.start(new_amount)
	else:
		#deactivate_lanturn()
		pass

func Flick_Lantern(flick_power: float): #Apply small random directional force to lantern
	var random_x = randf_range(-flick_power, flick_power)
	var random_z = randf_range(-flick_power, flick_power)
	
	var direction = Vector3(random_x, 0, random_z)
	
	physics.apply_central_force(direction * 100)
	pass

func PlayerStopped():
	if get_fuel_amount() > 0:
		if is_lanturn_on:
			var new_amount = fuel_timer.time_left +0.014 # Adds just enough time to lantern to make it seem slower
			if new_amount < fuel_value_in_seconds:
				fuel_timer.start(new_amount)

func PlayerMoving():
	if get_fuel_amount() > 0:
		if is_lanturn_on:
			#print("Resume normal lantern")
			pass

func QueryAmounts():
	print(unlocked_fuel_amount)
	print(current_fuel_amount)
	print(current_fuel_amount+ 1 < unlocked_fuel_amount)
	print(get_fuel_amount())
	print(get_fuel_amount_forUI())
	print(" ")
