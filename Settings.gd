extends Node

var Master_Volume = 1
var Music_Volume = 1
var SFX_Volume = 1

var sensitivity = 0.0025

#Audio Buss
var master_audio_bus: int
var music_audio_bus:int
var sfx_audio_bus:int

func _ready():
	master_audio_bus = AudioServer.get_bus_index("Master")
	music_audio_bus = AudioServer.get_bus_index("Music")
	sfx_audio_bus = AudioServer.get_bus_index("SFX")

#Set values
func Set_Master_Volume(val: int):
	Master_Volume = val
	if master_audio_bus != -1:
		AudioServer.set_bus_volume_db(master_audio_bus, linear_to_db(val))
	
	pass
func Set_Music_Volume(val: int):
	Music_Volume = val
	if music_audio_bus != -1:
		AudioServer.set_bus_volume_db(music_audio_bus, linear_to_db(val))
	pass
func Set_SFX_Volume(val: int):
	SFX_Volume = val
	if sfx_audio_bus != -1:
		AudioServer.set_bus_volume_db(sfx_audio_bus, linear_to_db(val))
	pass

func Set_Sensitivity(val: float):
	sensitivity = val/20000
	pass

#Get values
func Get_Master_Volume():
	return Master_Volume
func Get_Music_Volume():
	return Music_Volume
func Get_SFX_Volume():
	return SFX_Volume

func Get_Sensitivity():
	return sensitivity
