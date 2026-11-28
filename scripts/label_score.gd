extends Label

func _process(delta):
	text = "Score: " + GameManager.formatar_numero(GameManager.pontuacao)
	
