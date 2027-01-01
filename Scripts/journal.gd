extends Node3D

@onready var journal = $JournalModel
@onready var notepad = $Notepad
@onready var UI = $Journal
@onready var audio = $Book
@export var id: String


enum authors {
	CAMPER,
	OSTRO,
	LEVANT,
	SCIROCCO
}


var player: Node3D = null

@export var is_notepad: bool = false
@export var author : authors

func GetID():
	return id

func close():
	audio.play_book_close_SFX()
	UI.Close_Journal()

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	if is_notepad:
		journal.visible = false
		notepad.visible = true
	else:
		journal.visible = true
		notepad.visible = false

func interact():
	if(!UI.Is_Journal_Open()):
		audio.play_book_open_SFX()
		UI.Open_Journal()
	else:
		close()


func _process(_delta: float) -> void:
	if UI.Is_Journal_Open() and player:
		if player.Get_GUI().Get_Is_Looking_At_Interactable() == false:
			audio.play_book_close_SFX()
			UI.Close_Journal()
