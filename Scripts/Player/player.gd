extends CharacterBody3D

signal player_died

# references
@onready var stats = %Stats
@onready var audio = $Audio

@onready var camera = $Node3D
@onready var lens = $Node3D/Camera3D
@onready var GUI = $UI
@onready var lantern = get_node("/root/Forest/PhysicsLanternLamp/Lantern")
@onready var lanternUI = $UI/lanturn_settings_GUI

@onready var map = $"UI/Drawn Map"

@onready var coyote_timer = $CoyoteTime
@onready var autojump_timer = $AutoJump

@onready var zoneDetector = $"Zone Detector"
@onready var music = %Music

# control variables 
var target_velocity := Vector3.ZERO
var move_direction := Vector3.ZERO
var direction := Vector3.ZERO
var lunge_direction := Vector3.ZERO

var can_look = true
var look_dir: Vector2
var capMouse = true

# state machine variables
var can_jump = true
var can_jump_NOT_lunge = false
var jump_queued = false
var jumped = false
var jump_boost = 1.0
var locked = false

var on_floor: bool = true
var was_on_floor: bool = true

var accel # used for air and ground acceleration differences
var last_campfire_position: Vector3 = Vector3.ZERO

var tween1: Tween
var tween2: Tween

const JUMP_BOOST_AMOUNT = 4.65
const JUMP_BOOST_DECAY = 0.95

func _ready():
	last_campfire_position = global_position
	map.map_toggled.connect(on_map_toggled)
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED) # hides mouse cursor
	zoneDetector.player_died.connect(on_player_died)
	#Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE) # Use this to reveal it

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED and can_look:
		rotate_y(-event.relative.x * Settings.Get_Sensitivity())
		camera.rotate_x(-event.relative.y * Settings.Get_Sensitivity())
		
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-89), deg_to_rad(89))

func update_jump():
	locked = true
	accel = 65
	jump_boost *= (JUMP_BOOST_DECAY)

func _physics_process(delta: float) -> void:
	
	direction = Vector3.ZERO
	on_floor = is_on_floor()
	
	
	if on_floor:
		jump_boost = 1.0
		can_jump = true
		accel = stats.ground_acceleration
	else:
		accel = stats.air_acceleration
	if on_floor == false and was_on_floor == true:
		coyote_timer.start()
	
	if Input.is_action_pressed("W"):
		direction.z -= 1
	if Input.is_action_pressed("A"):
		direction.x -= 1
	if Input.is_action_pressed("S"):
		direction.z += 1
	if Input.is_action_pressed("D"):
		direction.x += 1
	
	
	if Input.is_action_just_pressed("Jump"):
		if (can_jump):
			target_velocity.y = stats.jump_inital_velocity
			jump_boost = JUMP_BOOST_AMOUNT
			can_jump = false
			jump_queued = false
			jumped = true
			lunge_direction = move_direction
			if stats.can_lunge == true and !can_jump_NOT_lunge:
				audio.play(audio.lunge)
				
				if tween1 and tween1.is_valid():
					tween1.kill()
				
				if tween2 and tween2.is_valid():
					tween2.kill()
				
				tween1 = create_tween()
				tween2 = create_tween()
				
				tween1.set_trans(Tween.TRANS_QUINT)
				tween1.set_ease(Tween.EASE_OUT)
				
				tween2.set_trans(Tween.TRANS_QUAD)
				tween2.set_ease(Tween.EASE_IN)
				
				lens.add_trauma(0.55)
				tween1.tween_property(lens, "fov", 100, 0.25)
				tween2.tween_property(lens, "fov", 90, 0.4)
			else:
				audio.play(audio.jump)
		elif can_jump == false and on_floor == false:
			autojump_timer.start()
			jump_queued = true
	if (jump_queued == true and is_on_floor() == true):
			target_velocity.y = stats.jump_inital_velocity
			jump_boost = JUMP_BOOST_AMOUNT
			can_jump = false
			jump_queued = false
			jumped = true
			lunge_direction = move_direction
			if stats.can_lunge == true:
				audio.play(audio.lunge)
			else:
				audio.play(audio.jump)
	
	# These dont do anything yet.
	if Input.is_action_pressed("Crouch"):
		pass
	if Input.is_action_pressed("Action"):
		pass
	
	# Jump state logic
	if jumped and !on_floor:
		update_jump()
	if on_floor and !was_on_floor and jumped:
		
		lens.add_trauma(0.75)
		jump_boost = 1.0
		stats.can_lunge = false
		lanternUI.ready_lunge()
		jumped = false
		locked = false

		audio.play(audio.jump)
		lunge_direction = Vector3.ZERO
	
	# Prevents vectors from being stupid (constant length)
	if direction != Vector3.ZERO:
		can_jump_NOT_lunge = false
		direction = direction.normalized()
		lantern.PlayerMoving() #Call to lantern to affect based on movement
	else:
		can_jump_NOT_lunge = true
		lantern.PlayerStopped() #Call to lantern to affect based on no movement
	
	# reset jump boost if no stamina
	if stats.can_lunge == false:
		jump_boost = 1.0
	
	move_direction = (transform.basis * direction).normalized()
	
	if on_floor and !was_on_floor: # Adds responsiveness
		accel *= 1.4
	
	var target = move_direction * stats.run_speed * jump_boost
	var lunge_target = lunge_direction * stats.run_speed * jump_boost
	if jump_boost == 1.0 and direction != Vector3.ZERO:
		target_velocity.x = move_toward(target_velocity.x, target.x, accel * delta)
		target_velocity.z = move_toward(target_velocity.z, target.z, accel * delta)
	else:
		target_velocity.x = lunge_target.x
		target_velocity.z = lunge_target.z
	
	
	# Y plane movement 
	if not is_on_floor():
		target_velocity.y += get_gravity().y * delta
	# Apply movement
	velocity = target_velocity
	
	if on_floor and direction != Vector3.ZERO:
		audio.play_dirt_footstep()
	

	move_and_slide()
	
	was_on_floor = on_floor

func on_player_died():
	die()

func die() -> void:
	print("player died")
	player_died.emit() #Tell everything that cares that player died
	global_position = last_campfire_position
	
	update_campfire_nodes()
	#set_physics_process(false)
	#set_process(false)

func update_campfire_nodes(): #When player dies use this to start the music at campfire
	var targets = get_tree().get_nodes_in_group("campfire_node")
	for target in targets:
		target.reset_music_on_death()

func _on_coyote_time_timeout() -> void:
	can_jump = false

func _on_auto_jump_timeout() -> void:
	jump_queued = false


func _on_lantern_toggle_lanturn(bool): #Communicator now that lantern has left player scene
	zoneDetector._on_lantern_toggle_lanturn(bool)
	pass # Replace with function body.

func Get_GUI():
	return GUI

func on_map_toggled():
	capMouse = !capMouse
	if capMouse:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
