extends WorldEnvironment

const VOL_FOG_DEFAULT = 0.005
const VOL_FOG_CAVE =  0.015

func _ready() -> void:
	environment.volumetric_fog_density = VOL_FOG_DEFAULT
