extends Control

var lock = false # may use this later
var tween: Tween

signal map_toggled

func _ready():
	visible = false

func show_map():
	lock = true
	map_toggled.emit()
	var start_pos = Vector2.ZERO + Vector2(size.x, 0)
	position = -start_pos
	visible = true
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self,"position:x",0, 0.25)
	await get_tree().create_timer(0.25).timeout
	lock = false

func hide_map():
	lock = true
	map_toggled.emit()
	var start_pos = Vector2.ZERO - Vector2(size.x, 0)
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self,"position:x",start_pos.x, 0.25)
	await get_tree().create_timer(0.25).timeout
	visible = false
	lock = false

func ToggleMap():
	if(visible == true):
		if lock == false:
			hide_map()
	elif lock == false:
		show_map()
