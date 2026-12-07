extends Control

const MENSAGENS := [
	"Infelizmente, essa batalha chegou ao fim, restando do mar apenas histórias.",
	"O planeta está em crise, com a cadeia alimentar extremamente afetada. 
	 O aquecimento global avança exponencialmente e o fim do planeta Terra está próximo",
	"No entanto, você lutou bravamente, e mesmo que tudo tenha-se encerrado, considere-se um verdadeiro herói",
	"Lembre-se: Isto trata-se apenas de um jogo. No mundo real, o ecossitema marítimico ainda pode ser salvo",
	"Objetos de plásticos e diversos outros resíduos são descartados no mar diariamente, afetando este ecossitema por inteiro",
	"Cada pequena escolha, como descartar o lixo corretamente, já constribui para a reversão desta situação caótica",
	"Recomece o jogo quando e quantas vezes quiser", 
	"Mas antes, leve essa mensagem para sua vida:", 
	" \"No mundo real, um verdadeiro herói não necessita de espadas, mas sim da consciência de fazer o que é certo e da vontade de mudar o mundo\""
]

const SEGUNDOS_POR_LETRA := 0.04
const TEMPO_LEITURA := 3.0

var rodando := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	%Estatisticas.hide()
	%Botoes.hide()
	visibility_changed.connect(_ao_mudar_visibilidade)
	call_deferred("_sequencia")
	
func _ao_mudar_visibilidade():
	if visible and not rodando:
		_sequencia()	

func _sequencia():
	rodando = true
	
	%label_resumo_score.text = 	"Pontuação: " + GameManager.formatar_numero(int(GameManager.pontuacao))			
	%label_resumo_kills.text = "Kills: " + GameManager.formatar_numero(GameManager.kills)
	%label_resumo_tempo.text = "Tempo sobrevivido: " + "%02d:%02d" % [floori(GameManager.tempo / 60.0), int(GameManager.tempo) % 60]
	%label_resumo_total_especial_utilizados.text = "Utilizou especial: " + str(GameManager.total_epeciais_utilizados) + " vezes"

	%Estatisticas.hide()
	%Botoes.hide()
	%label_game_over.show()
	
	for frase: String in MENSAGENS:
		var digitar := frase.length() * SEGUNDOS_POR_LETRA
		%label_game_over.text = frase
		%label_game_over.visible_ratio = 0.0
		create_tween().tween_property(%label_game_over, "visible_ratio", 1.0, digitar)
		await get_tree().create_timer(digitar + TEMPO_LEITURA).timeout
		if not is_inside_tree():
			return
		
	%label_game_over.hide()
	%Estatisticas.show()
	%Botoes.show()
	rodando = false	
