extends Control

var tween : Tween

@onready var title = $MarginContainer/VBoxContainer/Title
@onready var version = $MarginContainer/VBoxContainer/Version
@onready var start_button = $MarginContainer/VBoxContainer/Start
@onready var credits_button = $MarginContainer/VBoxContainer/Credits
@onready var exit_button = $MarginContainer/VBoxContainer/Exit
@onready var audio = $"../AudioStreamPlayer"

@onready var fade = $ColorRect

var hover = preload("res://Assets/Audio/SFX/lightningbulb-spacebar-click-keyboard-199448.mp3") 
var go = preload("res://Assets/Audio/SFX/Machines/Click.wav")

func _ready():
	title.modulate.a = 0
	version.modulate.a = 0
	start_button.modulate.a = 0
	credits_button.modulate.a = 0
	exit_button.modulate.a = 0
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_parallel(false)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN)
	
	tween.tween_property(title, "modulate:a", 1.0, 1.0)
	tween.tween_property(version, "modulate:a", 1.0, 0.5)
	tween.tween_property(start_button, "modulate:a", 1.0, 0.25)
	tween.tween_property(credits_button, "modulate:a", 1.0, 0.25)
	tween.tween_property(exit_button, "modulate:a", 1.0, 0.25)
	

func play_sound(sound):
	audio.stream = sound
	audio.pitch_scale = randf_range(0.95,1.05)
	audio.play()

func _StartButton_on_button_mouse_entered() -> void:
	play_sound(hover)

func _on_start_button_pressed() -> void:
	play_sound(go)
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_parallel(false)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN)
	
	tween.tween_property(fade, "color:a", 1.0, 1.0)
	
	await tween.finished
	get_tree().change_scene_to_file("res://plot.tscn")   


func _on_creditsButton_mouse_entered():
	play_sound(hover)


func _on_credits_button_pressed():
	play_sound(go)
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_parallel(false)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN)
	
	tween.tween_property(fade, "color:a", 1.0, 1.0)
	
	await tween.finished
	get_tree().change_scene_to_file("res://Credits.tscn") 


func _on_exitButton_mouse_entered():
	play_sound(hover)


func _on_exit_button_pressed():
	play_sound(go)
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_parallel(false)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN)
	
	tween.tween_property(fade, "color:a", 1.0, 1.0)
	
	await tween.finished
	get_tree().quit() 
