extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@onready var area_explosao = $area_explosao

var velocidade_subida := 150.0
var ponto_alvo: Vector2
var explodindo := false

func _ready():
	var viewport_size = get_viewport_rect().size
	ponto_alvo = Vector2(global_position.x, viewport_size.y / 2)
	anim.play("walking")
	
func _physics_process(delta: float) -> void:
	if explodindo:
		return
			
	if global_position.y > ponto_alvo.y:
		global_position.y -= velocidade_subida * delta
	else:
		explodir()
		
func explodir():
	explodindo = true
	anim.play("explosao")
	area_explosao.monitoring = true
	AudioManager.tocar_especial()
	await get_tree().create_timer(0.1).timeout		
	
	var pontos = 150
	for body in area_explosao.get_overlapping_bodies():
		if body.is_in_group("inimigos"):
			body.tomar_dano(999.0, false)
			pontos += 60
				
	GameManager.adicionar_pontos(pontos)
		
	await get_tree().create_timer(1.0).timeout
	queue_free()			
