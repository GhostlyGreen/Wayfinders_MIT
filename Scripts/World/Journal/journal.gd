extends Control

@onready var sprite 
@onready var fade = $fade
@onready var parent = get_parent()
@onready var journal = $CenterContainer/journalSprite
@onready var clipboard = $CenterContainer/journalSprite2
@onready var container = $CenterContainer

var CamperFont = preload("res://Assets/Visual/CamperFont.otf")
var Ost = preload("res://Assets/Visual/BeauRivage-Regular.ttf")
var Lev = preload("res://Assets/Visual/Merienda-VariableFont_wght.ttf")
var Sci = preload("res://Assets/Visual/CaveatBrush-Regular.ttf")

var tween: Tween

func show_journal():
	var start_pos = Vector2.ZERO + Vector2(0, container.size.y)
	sprite.text.scroll_to_line(0)
	container.position.y = start_pos.y
	
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_QUINT)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_parallel(true)
	
	visible = true
	sprite.visible = true
	fade.visible = true
	
	tween.tween_property(fade,"modulate:a", 1.0, 0.75)
	tween.tween_property(container,"position:y",0, 0.75)
	



func hide_journal():
	var start_pos = Vector2.ZERO + Vector2(0, container.size.y)
	
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_QUINT)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_parallel(true)
	
	tween.tween_property(container,"position:y",start_pos.y, 0.35)
	tween.tween_property(fade,"modulate:a", 0.0, 0.35)
	
	await get_tree().create_timer(0.35).timeout
	
	visible = false
	sprite.visible = false
	fade.visible = false

func _ready():
	if parent.is_notepad == false:
		sprite = journal
	else:
		sprite = clipboard
	visible = false
	sprite.visible = false
	fade.visible = false
	sprite.text.text = LogDb.get_text(get_parent().GetID())
	
	match parent.author:
		parent.authors.CAMPER:
			sprite.text.add_theme_font_override("normal_font", CamperFont)
		parent.authors.OSTRO:
			sprite.text.add_theme_font_override("normal_font", Ost)
		parent.authors.LEVANT:
			sprite.text.add_theme_font_override("normal_font", Lev)
		parent.authors.SCIROCCO:
			sprite.text.add_theme_font_override("normal_font", Sci)

func Is_Journal_Open():
	return sprite.visible

func Open_Journal():
	sprite.text.text = LogDb.get_text(get_parent().GetID()) #For easy testing
	show_journal()

func Close_Journal():
	hide_journal()
