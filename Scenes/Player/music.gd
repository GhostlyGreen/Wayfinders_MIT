extends AudioStreamPlayer

var fallen = preload("res://Assets/Audio/Music/fallen.mp3")
var chase = preload("res://Assets/Audio/Music/EyeOfTheForest.mp3")
var search = preload("res://Assets/Audio/Music/TheSearch.mp3")

var fade: Tween
var next_song: AudioStream

const FADE_TIME = 4.0

# This tracks what song to play
enum status {
	FALLEN,
	SEARCH,
	CHASE,
	WANDERING,
}
var state: status

func fade_out():
	if fade and fade.is_valid():
		fade.kill()
	fade = create_tween()
	fade.set_trans(Tween.TRANS_SINE)
	fade.set_ease(Tween.EASE_OUT)
	
	fade.tween_property(self, "volume_db", -80, FADE_TIME)
	await fade.finished
	stream = next_song
	if next_song == search:
		volume_db = -8
	else:
		volume_db = 0
	play()

func scan():
	match state:
		status.FALLEN:
			next_song = fallen
			fade_out()
		status.SEARCH:
			next_song = search
			fade_out()
		status.CHASE:
			next_song = chase
			fade_out()
		status.WANDERING:
			pass
			#next_song = wandering
			#fade_out()
	
