extends Node2D

var retomar_musica := false
var pos_musica := 0

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	$Musica.finished.connect($Musica.play)
	
func _process(_delta):
	$Musica.stream_paused = get_tree().paused			
		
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
