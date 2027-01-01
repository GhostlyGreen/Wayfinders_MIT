extends AudioStreamPlayer3D

@onready var lantern = get_parent()

var one = [
	preload("res://Assets/Audio/LanternMotifPackage/1st/Lantern Click 1-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/1st/Lantern Click 1-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/1st/Lantern Click 1-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/1st/Lantern Click 1-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/1st/Lantern Click 1-5.ogg"),
	]

var two = [
	preload("res://Assets/Audio/LanternMotifPackage/2nd/Lantern Click 2-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/2nd/Lantern Click 2-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/2nd/Lantern Click 2-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/2nd/Lantern Click 2-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/2nd/Lantern Click 2-5.ogg"),
]

var three = [
	preload("res://Assets/Audio/LanternMotifPackage/3rd/Lantern Click 3-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/3rd/Lantern Click 3-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/3rd/Lantern Click 3-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/3rd/Lantern Click 3-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/3rd/Lantern Click 3-5.ogg"),
]

var four = [
	preload("res://Assets/Audio/LanternMotifPackage/4th/Lantern Click 4-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/4th/Lantern Click 4-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/4th/Lantern Click 4-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/4th/Lantern Click 4-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/4th/Lantern Click 4-5.ogg"),
]

var five = [
	preload("res://Assets/Audio/LanternMotifPackage/5th/Lantern Click 5-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/5th/Lantern Click 5-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/5th/Lantern Click 5-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/5th/Lantern Click 5-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/5th/Lantern Click 5-5.ogg"),
]

var six = [
	preload("res://Assets/Audio/LanternMotifPackage/6th/Lantern Click 6-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/6th/Lantern Click 6-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/6th/Lantern Click 6-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/6th/Lantern Click 6-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/6th/Lantern Click 6-5.ogg"),
]

var seven = [
	preload("res://Assets/Audio/LanternMotifPackage/7th/Lantern Click 7-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/7th/Lantern Click 7-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/7th/Lantern Click 7-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/7th/Lantern Click 7-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/7th/Lantern Click 7-5.ogg"),
]

var eight = [
	preload("res://Assets/Audio/LanternMotifPackage/8th/Lantern Click 8-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/8th/Lantern Click 8-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/8th/Lantern Click 8-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/8th/Lantern Click 8-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/8th/Lantern Click 8-5.ogg"),
]

var nine = [
	preload("res://Assets/Audio/LanternMotifPackage/9th/Lantern Click 9-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/9th/Lantern Click 9-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/9th/Lantern Click 9-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/9th/Lantern Click 9-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/9th/Lantern Click 9-5.ogg"),
]

var ten = [
	preload("res://Assets/Audio/LanternMotifPackage/10th/Lantern Click 10-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/10th/Lantern Click 10-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/10th/Lantern Click 10-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/10th/Lantern Click 10-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/10th/Lantern Click 10-5.ogg"),
]

var eleven = [
	preload("res://Assets/Audio/LanternMotifPackage/11th/Lantern Click 11-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/11th/Lantern Click 11-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/11th/Lantern Click 11-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/11th/Lantern Click 11-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/11th/Lantern Click 11-5.ogg"),
]

var twelve = [
	preload("res://Assets/Audio/LanternMotifPackage/12th/Lantern Click 12-1.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/12th/Lantern Click 12-2.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/12th/Lantern Click 12-3.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/12th/Lantern Click 12-4.ogg"),
	preload("res://Assets/Audio/LanternMotifPackage/12th/Lantern Click 12-5.ogg"),
]

var all_sounds = [
	one,
	two,
	three, 
	four,  
	five,  
	six,  
	seven,  
	eight,  
	nine,  
	ten,  
	eleven,  
	twelve,  
]


func play_sound(sound):
	var sfx = sound.pick_random()
	stream = sfx
	play()

func play_for_fuel(amount: int):
	if amount >= 0 and amount <= all_sounds.size():
		var reversed_index = lantern.unlocked_fuel_amount - amount
		var normal_index = amount - lantern.unlocked_fuel_amount 
		play_sound(all_sounds[normal_index])	
