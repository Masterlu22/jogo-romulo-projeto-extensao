extends Node2D

var retomar_musica := false
var pos_musica := 0

func _process(_delta):
	if get_tree().paused:
		if $Musica.playing:
			pos_musica = $Musica.get_playback_position()
			$Musica.stop()
			retomar_musica = true
	elif retomar_musica:
		retomar_musica = false
		$Musica.play(pos_musica)	

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS				
		
func parar_musica():
	$Musica.stop()	
	
func reiniciar_musica():
	$Musica.stop()
	$Musica.play()
	
func alternar_mudo() -> bool:
	var bus = AudioServer.get_bus_index("Master")
	var mudo = not AudioServer.is_bus_mute(bus)
	AudioServer.set_bus_mute(bus, mudo)
	return mudo

func tocar_especial():
	$SomEspecial.play()
