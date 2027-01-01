extends Timer

### THIS SCRIPT IS NO LONGER USED ###
#
#signal darkness_consumed_player #Player listens to this event 
#
#@onready var audio = $"../Audio"
#
#@export var the_timer: Timer
#@export var time_in_dark_before_death = 2
#func _ready() -> void:
	

#func _on_timeout(): #when countdown is finished kill the player
	#darkness_consumed_player.emit()
	#audio.play_alerted()
#
#func _on_zone_detector_player_entered_dark(): #when player enters darkness start the timer
	#audio.play_darkness_swelling()
	#
	#the_timer.wait_time = time_in_dark_before_death
	#the_timer.start()
	#
	#
	#
#
#
#func _on_zone_detector_player_entered_light(): #When entering light pause and reset timer
	#the_timer.stop()
	#audio.stop_darkness_swelling()
