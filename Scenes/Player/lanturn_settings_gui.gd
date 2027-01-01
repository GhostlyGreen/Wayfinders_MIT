extends Control

@onready var lantern =  $PanelContainer/PanelContainer/TextureProgressBar
@onready var lunge = $PanelContainer/PanelContainer/TextureProgressBar/LungeIndicator
@onready var icon = $PanelContainer/PanelContainer/TextureProgressBar/ICON

var lunge_not_ready = preload("res://Assets/Sprites/Dial/SignReady.png")
var lunge_ready = preload("res://Assets/Sprites/Dial/SignNotReady.png")

var lamp_lit = preload("res://Assets/Sprites/Dial/Dial_Lit.png")
var lamp_off = preload("res://Assets/Sprites/Dial/Dial_Off.png")

var lantern_unlocked_display =[
	preload("res://Assets/Sprites/Dial/Frame/DialFrame1.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame2.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame3.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame4.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame5.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame6.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame7.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame8.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame9.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame10.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame11.png"),
	preload("res://Assets/Sprites/Dial/Frame/DialFrame12.png")
	
	
]

func ready_lunge():
	lunge.texture = lunge_ready

func not_ready_lunge():
	lunge.texture = lunge_not_ready

func lantern_tex_on():
	icon.texture = lamp_lit
	pass
func lantern_tex_off():
	icon.texture = lamp_off
	pass

func set_tex_unlocked_fuel(fuel_level: int,show_unlocked_fuel: bool):
	if(show_unlocked_fuel):
		if fuel_level >= 1 and fuel_level <= lantern_unlocked_display.size():
			lantern.texture_over = lantern_unlocked_display[fuel_level-1]
	else:
		lantern.texture_over = lantern_unlocked_display[11]
	pass
