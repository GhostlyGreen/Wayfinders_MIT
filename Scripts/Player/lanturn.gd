extends Timer # Script that handles toggling lanturn and providing player protection from dark

@export var the_timer: Timer

signal toggle_player_light(bool,float)

@export var fuel_amount = 1
func activate_lanturn():
	toggle_player_light.emit(true,fuel_amount)
