extends Control 
# NOTE references for the lantern UI are in the next node down. 
# Currently, all lantern UI uses that
# sorry for poor organization

@onready var audio = $"../Audio"
@onready var lantern =  get_node("/root/Forest/PhysicsLanternLamp/Lantern")
@onready var lanternGUI =  $lanturn_settings_GUI

#Interaction
var is_looking_at_interactable = false
var is_looking_at_prompt = false
@onready var raycast = %Detector
@onready var interact = $Interact
@onready var interact_Text_Value: Label = $Interact/InteractText/Prompt/MarginContainer/HBoxContainer/CHANGETHIS
@onready var prompt = $Prompt
@onready var prompt_Text_Value = $Prompt/PromptText/Text/MarginContainer/Text


#Pause Menu
@onready var settingsMenu = $Settings
@onready var mapMenu = $"Drawn Map"

func _ready() -> void:
	interact.visible = false
	prompt.visible = false

func _process(_delta: float) -> void:
	#region PauseMenu
	if Input.is_action_just_pressed("Pause"):
		if settingsMenu.is_Open():
			mapMenu.hide_map()
			settingsMenu.hide_settings()
			lantern.Menu_Opened_Set_Lock(true)
		else:
			mapMenu.show_map()
			settingsMenu.show_settings()
			lantern.Menu_Opened_Set_Lock(false)
	#endregion
	
	var collider = raycast.get_collider()
	if collider != null:
		#region Interaction
		if collider.collision_layer & (1 << 6): #Collider is interactable
			if collider.is_in_group("Interact_Campfire"):
				if collider.get_parent().isLit():
					if !lantern.is_needing_refill():
						interact.visible = false
					else:
						interact.visible = true
						interact_Text_Value.text = "warm firefly"
				else:
					interact.visible = true
					interact_Text_Value.text = "light campfire"
			#State switch
			if not is_looking_at_interactable:
				is_looking_at_interactable = true
				if !collider.is_in_group("Interact_Campfire"): #Exception because its already toggled above
					interact.visible = true

				#Interacts
				if collider.is_in_group("Interact_Firefly"):
					interact_Text_Value.text = "to pick up firefly"

				elif collider.is_in_group("Interact_Journal"):
					interact_Text_Value.text = "to inspect"

				elif collider.is_in_group("Interact_Lantern"):
					interact_Text_Value.text = "to grab lantern?"
				#Add new interaction here!
			
			#Interaction checking for input
			if Input.is_action_just_pressed("Action"):
				if collider.is_in_group("Interact_Campfire"):
					if collider.get_parent().isLit():
						lantern.Refill_Lantern()

				if collider.has_method("interact"):
					collider.interact()

				if collider.is_in_group("Interact_Firefly"):
					print("interacted with bug")
					if(!collider.get_parent().is_temp_collected):
						collider.get_parent().CollectFireFly()
						lantern.Add_Firefly()

				if collider.is_in_group("Interact_Lantern"):
					lantern.LanternWasPickedUp()
			
		#endregion
		#region Prompt
		elif collider.collision_layer & (1 << 7): #Collider is for prompt
			if not is_looking_at_prompt:
				is_looking_at_prompt = true
				prompt.visible = true
			
			if collider.is_in_group("Prompt_Charge"):
				if collider.get_parent().isOff():
					prompt_Text_Value.text = "Seems Unpowered" 
				else:
					prompt.visible = false
			elif collider.is_in_group("Prompt_Roadsign_First"):
				prompt_Text_Value.text = "Starkiss Lake"
			elif collider.is_in_group("Prompt_Roadsign_Second"):
				prompt_Text_Value.text = "The Troop"
			elif collider.is_in_group("Prompt_Reststop"):
				prompt_Text_Value.text = "Welcome to the Troop"
			elif collider.is_in_group("Prompt_Mineshaft"):
				prompt_Text_Value.text = "Keepers Mine"
			elif collider.is_in_group("Prompt_Cave_Directions_1"):
				prompt_Text_Value.text = "Sector 2"
			elif collider.is_in_group("Prompt_Cave_Directions_2"):
				prompt_Text_Value.text = "Sector 1"
			elif collider.is_in_group("Prompt_Trans_Directions_1"):
				prompt_Text_Value.text = "Main road"
			elif collider.is_in_group("Prompt_Trans_Directions_2"):
				prompt_Text_Value.text = "Mineshaft"
			elif collider.is_in_group("Prompt_Body"):
				prompt_Text_Value.text = "Thats a body..."
			pass
		#endregion

	else:
		if is_looking_at_interactable:
			is_looking_at_interactable = false
			interact.visible = false
			
		if is_looking_at_prompt:
			is_looking_at_prompt = false
			prompt.visible = false
	

func Get_Is_Looking_At_Interactable():
	return is_looking_at_interactable
