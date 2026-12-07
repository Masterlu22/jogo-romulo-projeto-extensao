extends CharacterBody2D

var knockback := Vector2.ZERO
var velocidade := 170.0
var player: Node2D
var vida := 100.0
var alvo_especial = null
var indo_para_tartaruga := false
var morrendo := false

@onready var barra_vida = $Barra_vida_sacola


func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	if morrendo:
		return
	
	if knockback.length() > 1.0:
		velocity = knockback
		knockback = knockback.move_toward(Vector2.ZERO, 20.0)
	elif alvo_especial and is_instance_valid(alvo_especial):
		var direcao: Vector2 = (alvo_especial.global_position - global_position).normalized()
		velocity = direcao * velocidade
	elif GameManager.atordoado and not indo_para_tartaruga:
		velocity = Vector2.ZERO
	elif player:
		var direcao := (player.global_position - global_position).normalized()
		velocity = direcao * velocidade
		
	move_and_slide()
		
	for i in get_slide_collision_count():
		var colisao = get_slide_collision(i)
		if colisao.get_collider() == player:
			velocity = Vector2.ZERO
	
	_checar_dano_continuo()		

func tomar_dano(quantidade: float, com_som := true):
	if morrendo:
		return
	
	vida -= quantidade
	barra_vida.value = vida
	if com_som:
		$SomDano.pitch_scale = randf_range(0.9, 1.1)
		$SomDano.play()		
	
	if vida <= 0:
		morrer()
		return
	
	if player:
		var direcao = (global_position - player.global_position).normalized()
		knockback = direcao * 200.0
	
	modulate = Color.RED
	await get_tree().create_timer(0.2).timeout
	if not morrendo:
		modulate = Color.WHITE
	
func morrer():
	if morrendo:
		return	
		
	morrendo = true
	
	GameManager.adicionar_kill()
	remove_from_group("inimigos")
	
	if indo_para_tartaruga and alvo_especial and is_instance_valid(alvo_especial):
		var outros = get_tree().get_nodes_in_group("inimigos")		
		if outros.size() > 0:
			outros[randi() % outros.size()].set_alvo(alvo_especial)
		else:
			GameManager.atordoado = false
		
	modulate = Color.WHITE
	velocity = Vector2.ZERO
	barra_vida.visible = false
	remove_from_group("inimigos")
	$CollisionShape2D.set_deferred("disabled", true)
	$area_dano.set_deferred("monitoring", false)
	$AnimatedSprite2D.play("morte")
	await $AnimatedSprite2D.animation_finished
	queue_free()	
				
func set_alvo(alvo):
	alvo_especial = alvo	
	indo_para_tartaruga = true
	$area_dano.collision_mask |= 8
		
func _on_area_dano_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.tomar_dano(global_position)
	elif body.is_in_group("tartarugas"):
		body.ser_eliminada()
		alvo_especial = null	
		indo_para_tartaruga = false
		$area_dano.collision_mask &= ~8
		GameManager.tartaruga_eliminada()

func _checar_dano_continuo():
	if GameManager.atordoado:
		return
	for body in $area_dano.get_overlapping_bodies():
		if body.is_in_group("player"):
			body.tomar_dano(global_position)
			break		
