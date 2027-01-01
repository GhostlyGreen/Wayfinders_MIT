extends Area3D
class_name music_detector

enum status {
	FALLEN,
	SEARCH,
	CHASE,
	WANDERING,
}
@export var state: status

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("entered: ", body)
		var music = body.music
		music.state = state
		if music.has_method("scan"):
			music.scan()

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("exitted: ", body)
		var music = body.music
		music.state = music.status.WANDERING
		if music.has_method("scan"):
			music.scan()
