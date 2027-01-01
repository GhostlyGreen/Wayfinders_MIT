extends AudioStreamPlayer3D

# NOTE GUI SOUNDS
var book_opening = preload("res://Assets/Audio/SFX/Book/OpenBook.mp3")
var book_closing = preload("res://Assets/Audio/SFX/Book/CloseBook.wav")

func get_pitch_mod():
	var pitch = randf_range(0.95, 1.05)
	return pitch

func play_book_open_SFX():
	stream = book_opening
	pitch_scale = get_pitch_mod()
	play()
	pass
func play_book_close_SFX(): 
	stream = book_closing
	pitch_scale = get_pitch_mod()
	play()
	pass
