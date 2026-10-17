extends Node

var tempo := 0.0
var pontuacao := 0
var vidas := 3
var especial := 0.0
var atordoado := false

func _process(delta):
	tempo += delta

func reset():
	print("reset chamado")
	tempo = 0.0
	pontuacao = 0
	vidas = 3
	especial = 0.0

func adicionar_pontos(valor: int):
	pontuacao += valor
	especial = min(100.0, especial + valor * 0.02)
	
func perder_vida():
	atordoado = true
	
	var tartarugas = Engine.get_main_loop().get_nodes_in_group("tartarugas")
	var inimigos = Engine.get_main_loop().get_nodes_in_group("inimigos")

	if tartarugas.size() > 0:
		var tartaruga_alvo = tartarugas[randi() % tartarugas.size()]
		var inimigo = inimigos[randi() % inimigos.size()]
		inimigo.set_alvo(tartaruga_alvo)		

func tartaruga_eliminada():
	atordoado = false
	
	var hud = Engine.get_main_loop().root.get_node("Cenario/CanvasLayer")
	var nome_vida = "icon_vida" + ("" if vidas == 1 else str(vidas))
	var nome_tartaruga = "icon_tartaruga" + ("" if vidas == 1 else str(vidas))
	
	hud.get_node("HBoxContainer3/" + nome_vida).visible = false
	hud.get_node("HBoxContainer4/" + nome_tartaruga).visible = false
	
	vidas -= 1
	print("vidas restantes ", vidas)
	
	if vidas <= 0:
		atordoado = false
		await Engine.get_main_loop().create_timer(0.5).timeout
		Engine.get_main_loop().change_scene_to_file("res://game_over.tscn")
	
	var player = get_tree().get_first_node_in_group("player")
	if player:	
		player.imune = true
		await get_tree().create_timer(1.5).timeout
		if is_instance_valid(player):
			player.imune = false
	
func ativar_especial():
	if especial < 100.0:
		return
		
	especial = 0.0
	
	var cena_baiacu = preload("res://personagens coadjuvantes/baiacuCoadjuvante.tscn") 
	var cenario = Engine.get_main_loop().root.get_node("Cenario")
	var viewport_size = Engine.get_main_loop().root.get_viewport().get_visible_rect().size
	
	for i in range(3):
		var baiacu = cena_baiacu.instantiate()
		baiacu.global_position = Vector2(viewport_size.x * (i + 1) / 4.0, viewport_size.y + 100)
		cenario.add_child(baiacu)	
	
	
