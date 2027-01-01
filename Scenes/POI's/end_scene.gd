extends Node3D

var tween : Tween

func _on_area_3d_2_body_entered(body: Node3D) -> void:
	pass


func _on_area_3d_2_body_exited(body: Node3D) -> void:
	pass # Replace with function body.


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		if tween and tween.is_valid():
			tween.kill()
		tween = create_tween()
		tween.set_trans(Tween.TRANS_SINE)
		tween.set_ease(Tween.EASE_OUT)
		CreditsMusic.audio.volume_db = -40
		tween.tween_property(CreditsMusic.audio, "volume_db", 0, 4.0)
		CreditsMusic.audio.play()
