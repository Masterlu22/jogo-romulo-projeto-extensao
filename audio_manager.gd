extends Node2D

func tocar_musica():
	if not $Musica.playing:
		$Musica.play()		
		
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
