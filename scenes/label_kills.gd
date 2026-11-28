extends Label

func _ready() -> void:
	GameManager.kills_mudou.connect(_atualizar)
	_atualizar(GameManager.kills)

func _atualizar(total: int):
	text = "Kills: " + GameManager.formatar_numero(total)
