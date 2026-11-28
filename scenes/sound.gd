extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready():
	_atualizar_visual(AudioServer.is_bus_mute(AudioServer.get_bus_index("Master")))
	pressed.connect(_ao_pressionar)
	
func _ao_pressionar():
	_atualizar_visual(AudioManager.alternar_mudo())

func _atualizar_visual(mudo: bool):
	modulate = Color(1, 1, 1, 0.5) if mudo else Color.WHITE
