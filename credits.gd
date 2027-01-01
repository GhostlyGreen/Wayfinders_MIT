extends Control

@onready var label1 = $TextureRect/MarginContainer/HBoxContainer/RichTextLabel
@onready var label2 = $TextureRect/MarginContainer/HBoxContainer/RichTextLabel2

var tween: Tween

@export var label1txt :=  """Last login: Mon Aug 31 6:16:32 on console

Wayfinders@DCF ~ % Team
WarrenPeace 
Loaka 
GhostlyGreen
Flez

Wayfinders@DCF ~ % Programming
WarrenPeace
GhostlyGreen

Wayfinders@DCF ~ % Art
WarrenPeace
Flez

Wayfinders@DCF ~ % Music
Loaka
GhostlyGreen
"""

@export var label2txt :=  """Wayfinders@DCF ~ % Story
GhostlyGreen
WarrenPeace

Wayfinders@DCF ~ % Playtesters
Deltinum

Wayfinders@DCF ~ % Farewell
Thank you for playing!

Wayfinders@DCF ~ % Inspired by
Outer Wilds
Silent Hill 2
A Short Hike
Fallout New Vegas
Subnautica 

Wayfinders@DCF ~ % cd
Wayfinders@DCF ~ % ||"""

signal go_next

var state = 0
var last_char_count := 0
var current_text := ""

func _ready() -> void:
	go_next.connect(on_go_next)
	say(label1txt)
	label2.visible_characters = 0

func _process(delta):
	if Input.is_action_just_pressed("Test_Activate_Lanturn"):
		get_tree().change_scene_to_file("res://main_menu.tscn")  

func say(text: String):
	if tween: tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN)
	label1.text = text
	label1.visible_characters = 0
	last_char_count = 0
	current_text = text

	var text_length := text.length()
	var chars_per_second := 25.0
	var duration := text_length / chars_per_second
	tween.tween_method(_on_char_reveal, 0, text.length(), duration)

	await tween.finished
	state += 1
	go_next.emit()

func say2(text: String):
	if tween: tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN)
	label2.text = text
	label2.visible_characters = 0
	last_char_count = 0
	current_text = text

	var text_length := text.length()
	var chars_per_second := 25.0
	var duration := text_length / chars_per_second
	tween.tween_method(_on_char_reveal2, 0, text.length(), duration)

	await tween.finished
	state += 1
	go_next.emit()

func _on_char_reveal(char_count: int):
	label1.visible_characters = char_count
	if char_count > last_char_count:
		last_char_count = char_count
		var letter := current_text[char_count - 1]
		if letter.strip_edges() != "":
			play_sfx()

func _on_char_reveal2(char_count: int):
	label2.visible_characters = char_count
	if char_count > last_char_count:
		last_char_count = char_count
		var letter := current_text[char_count - 1]
		if letter.strip_edges() != "":
			play_sfx()

func play_sfx():
	$AudioStreamPlayer.pitch_scale = randf_range(0.8,1.2)
	$AudioStreamPlayer.play()

func on_go_next():
	if state == 1:
		say2(label2txt)
