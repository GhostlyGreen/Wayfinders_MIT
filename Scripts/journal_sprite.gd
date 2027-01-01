extends TextureRect

@export var debug = false
@onready var text = $RichTextLabel

func _ready() -> void:
	text.scroll_active = true
	if debug:
		print("paused: ", get_tree().paused)
		print("mouse_filter: ", mouse_filter)
		print("rect: ", get_global_rect())

#paused: false
#mouse_filter: 1
#rect: [P: (719.0001, 271.0), S: (487.7105, 543.5089)]
