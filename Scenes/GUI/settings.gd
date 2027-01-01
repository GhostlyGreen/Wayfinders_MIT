extends Control

@onready var audio = $"../../Audio"

var lock = false # may use this later
var tween: Tween

signal settings_toggled
func _ready():
	visible = false



#region Toggling
func is_Open():
	if visible:
		return true
	else:
		return false

func show_settings():
	lock = true
	settings_toggled.emit()
	var start_pos = Vector2.ZERO + Vector2(size.x, 0)
	position = start_pos * 2
	visible = true
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self,"position:x",0, 0.25)
	audio.open_Map_SFX()
	await get_tree().create_timer(0.25).timeout
	lock = false

func hide_settings():
	lock = true
	settings_toggled.emit()
	var start_pos = Vector2.ZERO + Vector2(size.x, 0)
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self,"position:x",start_pos.x, 0.25)
	audio.open_Map_SFX()
	await get_tree().create_timer(0.25).timeout
	visible = false
	lock = false

func ToggleSettings():
	if(visible == true):
		if !lock:
			hide_settings()
	elif !lock:
		show_settings()
#endregion


func _on_master_volume_changed(value):
	Settings.Set_Master_Volume(value)


func _on_sens_value_changed(value):
	Settings.Set_Sensitivity(value)


func _on_music_volume_changed(value):
	Settings.Set_Music_Volume(value)


func _on_sfx_volume_changed(value):
	Settings.Set_SFX_Volume(value)
