extends Node3D

@onready var fade = $ColorRect

var tween : Tween

func _ready() -> void:
	fade.color.a = 1.0
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_parallel(false)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	
	tween.tween_property(fade, "color:a", 0.0, 1.0)
